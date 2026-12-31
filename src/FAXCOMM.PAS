{ Fax command-line API. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit FaxComm;
interface
uses Imports;
type
  TObjectView4 = object
    Fields: record case byte of
      255: (x: array[0..950] of byte);
      0: (DataView: TFields);
      1: (DataView2: TFields2);
      2: (DataView3: TFields3);
      3: (DataView4: TFields4);
      4: (DataView5: TFields5);
      5: (DataView6: TFields6);
      6: (DataView7: TFields7);
      7: (DataView8: TFields8);
      8: (DataView9: TFields9);
      9: (DataView10: TFields10);
    end;
    constructor InitFaxComm;
  end;
  TObjectView5 = object
    Fields: record case byte of
      255: (x: array[0..950] of byte);
      0: (DataView11: TFields11);
      1: (DataView10: TFields10);
      2: (DataView12: TFields12);
      3: (DataView4: TFields4);
      4: (DataView3: TFields3);
      5: (DataView2: TFields2);
      6: (DataView: TFields);
    end;
    destructor UpdateFaxComm;
  end;
function ReadFaxComm(var Arg4): byte;
function FaxCommReadFaxComm(var Arg4): word;
function FaxCommReadFaxComm2(var Arg4): word;
procedure FaxCommReadFaxComm3(var Arg2; Arg3: byte; var Arg4);
procedure SeekFaxComm(Arg3: longint; var Arg4);
function GetFaxComm(var Arg4): longint;
function FaxCommGetFaxComm(Arg4: real): string;
function FaxCommGetFaxComm3(Arg3: longint; var Arg4): integer;
function FaxCommReadReset(Arg11: TStr79; Arg3: string; var Arg4): integer;
function FaxCommGetFaxComm4(Arg3: TStr79; Arg4: string): longint;
implementation

constructor TObjectView4.InitFaxComm;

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
  FaxCArea12 := 0;
end;


destructor TObjectView5.UpdateFaxComm;

begin
  if Fields.DataView11.f<>nil then begin
    freemem(Fields.DataView11.f, Fields.DataView10.f);                { Return the work area to the heap. }
  end;
  freemem(pointer(Fields.DataView12.f), 2048);
  UpdateScriStac2(1, PByte(Fields.DataView4.f)^);
  UpdateScriQueu2(1, PByte(Fields.DataView3.f)^);
  UpdateScriStac2(1, PByte(Fields.DataView2.f)^);
  UpdateScriStac2(1, PByte(Fields.DataView.f)^);
end;


function ReadFaxComm(var Arg4): byte;
var
  Value: byte;

begin
  if TFields8(Arg4).f<>0 then begin
    ReadFaxComm := PItems(TFields11(Arg4).f)^[TFields13(Arg4).f];
    inc(TFields13(Arg4).f);
  end else begin
    blockread(TFields14(Arg4), Value, 1);                             { Read the next block. }
    if ioresult=0 then begin
    end;
    ReadFaxComm := Value;
  end;
end;


function FaxCommReadFaxComm(var Arg4): word;
var
  Num: word;

begin
  if TFields8(Arg4).f<>0 then begin
    move(PItems(TFields9(Arg4).f)^[TFields13(Arg4).f], Num, 2);       { Copy the data to the destination. }
    FaxCommReadFaxComm := Num;
    inc(TFields13(Arg4).f, 2);
  end else begin
    blockread(TFields14(Arg4), Num, 2);
    if ioresult=0 then begin
    end;
    FaxCommReadFaxComm := Num;
  end;
end;


function FaxCommReadFaxComm2(var Arg4): word;
var
  Num: TByteArray2;
  Num2: word;

begin
  if TFields8(Arg4).f<>0 then begin
    move(PItems(TFields9(Arg4).f)^[TFields13(Arg4).f], Num2, 4);      { Copy the data to the destination. }
    FaxCommReadFaxComm2 := Num2;
    inc(TFields13(Arg4).f, 4);
  end else begin
    blockread(TFields14(Arg4), Num2, 4);
    if ioresult=0 then begin
    end;
    FaxCommReadFaxComm2 := Num2;
  end;
end;


procedure FaxCommReadFaxComm3(var Arg2; Arg3: byte; var Arg4);

begin
  if TFields8(Arg4).f<>0 then begin
    { Copy the data to the destination. }
    move(PItems(TFields9(Arg4).f)^[TFields13(Arg4).f], byte(Arg2), Arg3);
    inc(TFields13(Arg4).f, Arg3);
  end else begin
    blockread(TFields14(Arg4), byte(Arg2), Arg3);
    if ioresult=0 then begin
    end;
  end;
end;


procedure SeekFaxComm(Arg3: longint; var Arg4);
var
  ArgView: word absolute Arg3;

begin
  if TFields8(Arg4).f<>0 then begin
    TFields13(Arg4).f := ArgView;
  end else begin
    {$I+}seek(TFields14(Arg4), Arg3); {$I-}
  end;
end;


function GetFaxComm(var Arg4): longint;

begin
  if TFields8(Arg4).f<>0 then begin
    GetFaxComm := TFields13(Arg4).f;
  end else begin
    {$I+}GetFaxComm := filepos(TFields14(Arg4)); {$I-}                { Read the current record number. }
  end;
end;


function FaxCommGetFaxComm(Arg4: real): string;
var
  Temp: TByteArray1;
  Total: TStr30;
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


function FaxCommGetFaxComm3(Arg3: longint; var Arg4): integer;
var
  Num: word;
  Addr: pointer;
  Num3: word;
  Num4: word;
  Value3: byte;
  Temp3: TByteArray1;
  Num5: word;
  Total2: longint;
  Total3: longint;
  Total4: longint;
  Total: longint;
  Total5: longint;
  Num6: word;
  Temp4: TByteArray2;
  Temp5: string;
  Temp6: string;
  Temp7: string;
  Letter: char;
  Letter2: char;
  Value4: byte;
  Letter3: char;
  Value5: byte;
  Value6: byte;
  Letter4: char;
  Temp8: TByteArray1;
  Temp9: real;
  Temp10: real;
  Temp11: word;
  Num7: word;
  Temp12: TByteArray8;
  Num8: word;
  Num9: word;
  Num10: word;
  Num11: word;
  Num12: word;
  Temp13: TByteArray2;
  Num13: word;
  Num14: word;
  Num15: word;
  Num16: word;
  Temp14: TByteArray128;
  Num17: word;
  Num18: word;
  Value7: byte;
  Letter5: char absolute Temp5;
  Letter6: char absolute Num5;
  Temp15: TFields16 absolute Temp5;
  Temp16: TFields18 absolute Temp10;
  Num19: word absolute Temp10;
  Temp17: TFields18 absolute Temp9;
  Num20: word absolute Temp9;
  Value8: byte absolute Total5;
  Value9: byte absolute Total;
  Letter7: char absolute Temp11;
  Temp18: TFields25 absolute Num16;
  Value10: byte absolute Num16;
  Temp19: TFields25 absolute Num15;
  Value11: byte absolute Num15;
  Temp20: TFields25 absolute Num14;
  Value12: byte absolute Num14;
  Temp21: TFields25 absolute Num13;
  Value13: byte absolute Num13;
  Num21: word absolute Total;
  Temp22: TFields14 absolute Temp14;
  Temp23: TByteArray256 absolute Temp5;

  procedure FaxCommUpdateFaxComm;
  var
    Temp24: TByteArray8;
    Total6: longint;
    Temp25: TByteArray8 absolute Temp24;

  begin
    NewTimerSecs(Temp24, 600);
    Total6 := LeadingNumber(GetScriQueu(PByte(Addr)^))*10;
    while GetApTimer(Temp25)<Total6 do begin
      TaskEnvUpdateTaskEnv5;
    end;
  end;


  procedure FaxCommUpdateFaxComm2(Arg13: byte; Arg14: byte; Arg15: byte; Arg16: byte; Arg17: byte; Arg18: byte; Arg19:
  byte;
    Arg20: byte; Arg21: byte; Arg22: string);

  begin
    { Save the screen for the dialogue. }
    OpenWindow(Arg13, Arg14, char(Arg15), char(Arg16), char(Arg19), char(Arg20), Arg17, Arg18, char(Arg21), Arg22);
  end;


  function FaxCommGetFaxComm2: boolean;

  begin
    if TFields8(Arg4).f=0 then begin
      {$I+}FaxCommGetFaxComm2 := eof(TFields14(Arg4)); {$I-}
    end else begin
      FaxCommGetFaxComm2 := TFields13(Arg4).f>=TFields10(Arg4).f;
    end;
  end;


  procedure FaxCommWriteWrite;
  var
    Temp26: TStr13;
    Total7: longint;
    Temp27: TByteArray26;
    Total8: longint;

  begin
    PortResult := 9917;
    Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
    Letter5 := chr(0);
    if ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then begin
      Temp5 := GetScriQueu(PByte(Addr)^);
    end;
    if Letter5<>#0 then begin
      HostArea := 1000;
      ApAbsPclSetStatus2(ExtPArea, XferArea, HostArea);
      Letter2 := chr(1);
      Total8 := 0;
      while length(WordAt(Temp5, ord(Letter2)))<>0 do begin
        Temp6 := WordAt(Temp5, ord(Letter2));
        FindFirst(Temp6, 32, Temp27);                                 { Start the directory search. }
        while DosStatus=0 do begin
          ApAbsPclSetStatus3(ExtPArea, XferArea, ApmiApmoGetApmiApmo8(Temp6)+'\'+Temp26);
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
      ApAbsPclUpdateApAbsPcl18(longint(ExtPArea), XferArea, HostArea);
    end;
  end;


begin
  Addr := new(PObjectView2, InitScriQueu);
  SeekFaxComm(Arg3, byte(Arg4));
  FaxCommGetFaxComm3 := 0;
  Num3 := 0;
  while not FaxCommGetFaxComm2 and ((Num3=0) and (FaxCArea12=0)) do begin
    Num := FaxCommReadFaxComm(byte(Arg4));
    Value3 := ReadFaxComm(byte(Arg4));
    while (Value3<>0) and (Num3=0) do begin
      while (Value3<>0) and (Num3=0) do begin
        case Value3 of
          1: begin
            Num5 := FaxCommReadFaxComm(byte(Arg4));
            Letter5 := Letter6;
            FaxCommReadFaxComm3(Temp15.f, ord(Letter6), byte(Arg4));
            UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
          end;
          2: begin
            UpdateScriStac(ScriVariGetScriVari(FaxCommReadFaxComm(byte(Arg4)), PByte(TFields17(Arg4).f)^), PByte(TFields(
  Arg4).f)^);
          end;
          4: begin
            Total2 := FaxCommReadFaxComm2(byte(Arg4));
            UpdateScriStac(LongStr(Total2), PByte(TFields(Arg4).f)^);
          end;
          5: begin
            Num6 := FaxCommReadFaxComm(byte(Arg4));
            UpdateScriStac(LongStr(Num6), PByte(TFields(Arg4).f)^);
          end;
          6: begin
            Total2 := FaxCommReadFaxComm2(byte(Arg4));
            Letter5 := chr(4);
            move(Total2, Temp15.f, 4);                                { Copy the data to the destination. }
            UpdateScriStac(Temp5, PByte(TFields4(Arg4).f)^);
          end;
          3: begin
            Num4 := FaxCommReadFaxComm(byte(Arg4));
            case Num4 of
              20002: begin
                Temp6 := GetScriStac(PByte(TFields(Arg4).f)^);
                Temp7 := GetScriStac(PByte(TFields(Arg4).f)^);
                val(Temp6, Temp9, Num17);
                val(Temp7, Temp10, Num18);                            { Read the number and return the error position. }
                if (Num17=0) and (Num18=0) then begin
                  UpdateScriStac(FaxCommGetFaxComm(Temp9+Temp10), PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac(Temp7+Temp6, PByte(TFields(Arg4).f)^);
                end;
              end;
              20003: begin
                UpdateScriStac(FaxCommGetFaxComm(StrUtilGetStrUtil44(GetScriStac(PByte(TFields(
  Arg4).f)^))-StrUtilGetStrUtil44(GetScriStac(PByte(TFields(Arg4).f)^))),
    PByte(TFields(Arg4).f)^);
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
                val(Temp6, Temp9, Num17);                             { Read the number and return the error position. }
                val(Temp7, Temp10, Num18);
                if (Num17=0) and (Num18=0) then begin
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
                val(Temp6, Temp9, Num17);                             { Read the number and return the error position. }
                val(Temp7, Temp10, Num18);
                if (Num17=0) and (Num18=0) then begin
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
                val(Temp6, Temp9, Num17);                             { Read the number and return the error position. }
                val(Temp7, Temp10, Num18);
                if (Num17=0) and (Num18=0) then begin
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
                val(Temp6, Temp9, Num17);                             { Read the number and return the error position. }
                val(Temp7, Temp10, Num18);
                if (Num17=0) and (Num18=0) then begin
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
                UpdateScriStac(FaxCommGetFaxComm(StrUtilGetStrUtil55(Temp16.f, Num19, Temp17.f, Num20)), PByte(TFields(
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
                  WinPArea12 := Letter4;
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
                UpdateScriStac(WordAt(TFields19(Arg4).f, LeadingNumber(Temp15.f)), PByte(TFields(Arg4).f)^);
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
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea102View[ord(Letter)].a<>0)) then begin
                  readln(ExecArea23View[ord(Letter)].a, Temp5);       { Read through the end of the line. }
                  DosStatus := ioresult;
                  UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
                end;
              end;
              20601: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea102View[ord(Letter)].a<>0)) then begin
                  {$I+}UpdateScriStac(LongStr(shortint(eof(ExecArea23View[ord(Letter)].a))), PByte(TFields(Arg4).f)^);
  {$I-}
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20602: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea102View[ord(Letter)].a<>0)) then begin
                  UpdateScriStac(LongStr(CostCompGetCostComp7(ExecArea23View2[ord(Letter)])), PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20603: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea102View[ord(Letter)].a<>0)) then begin
                  UpdateScriStac(LongStr(CostCompGetCostComp6(ExecArea23View2[ord(Letter)])), PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20604: begin
                Letter2 := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea103View[ord(Letter)].a<>0)) then begin
                  Letter5 := Letter2;
                  { Read the next block. }
                  blockread(CnstArea104View[ord(Letter)].a, Temp15.f, ord(Letter2), Temp11);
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
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea103View[ord(Letter)].a<>0)) then begin
                  {$I+}UpdateScriStac(LongStr(shortint(eof(CnstArea104View[ord(Letter)].a))), PByte(TFields(Arg4).f)^);
  {$I-}
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20606: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea103View[ord(Letter)].a<>0)) then begin
                  {$I+}UpdateScriStac(LongStr(filepos(CnstArea104View[ord(Letter)].a)), PByte(TFields(Arg4).f)^); {$I-}
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20607: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if (Letter>=#1) and ((Letter<=#4) and (CnstArea103View[ord(Letter)].a<>0)) then begin
                  {$I+}UpdateScriStac(LongStr(filesize(CnstArea104View[ord(Letter)].a)), PByte(TFields(Arg4).f)^); {$I-}
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20700: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
                FindFirst(Temp5, ord(Letter), FaxCArea19);            { Start the directory search. }
                if DosStatus=0 then begin
                  UpdateScriStac(FaxCArea20, PByte(TFields(Arg4).f)^);
                end;
              end;
              20800: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                if TimerExpired(TFields24(Arg4).f[ord(Letter)]) then begin
                  UpdateScriStac('1', PByte(TFields(Arg4).f)^);
                end else begin
                  UpdateScriStac('0', PByte(TFields(Arg4).f)^);
                end;
              end;
              20801: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                UpdateScriStac(LongStr(GetApTimer(TFields24(Arg4).f[ord(Letter)])), PByte(TFields(Arg4).f)^);
              end;
              21300: begin
                Num7 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(word(mem[Temp11: Num7])), PByte(TFields(Arg4).f)^);
              end;
              21301: begin
                fillchar(Num16, 20, 0);                               { Initialise the work area. }
                Num9 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num10 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num12 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num13 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num14 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num15 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Num16 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Intr(ord(Letter), Num16);
                Temp5 := LongStr(word(Temp18.f))+' '+LongStr(word(Value10))+' '+LongStr(word(
    Temp19.f))+' '+LongStr(word(Value11))+' '+LongStr(word(Temp20.f))+' '+LongStr(word(Value12))+
    ' '+LongStr(word(Temp21.f))+' '+LongStr(word(Value13))+' '+LongStr(Num12)+' '+LongStr(Num11)+' '+
    LongStr(Num10)+' '+LongStr(Num9)+' '+LongStr(Num8);
                UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
              end;
              21302: begin
                Temp11 := LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^));
                UpdateScriStac(LongStr(word(port[Temp11])), PByte(TFields(Arg4).f)^);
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
                UpdateScriStac(LongStr(random(Num21)), PByte(TFields(Arg4).f)^);
              end;
              21502: begin
                UpdateScriStac(LongStr(word(ord(TFields26(Arg4).f))), PByte(TFields(Arg4).f)^);
              end;
              21501: begin
                Letter := char(LeadingNumber(GetScriStac(PByte(TFields(Arg4).f)^)));
                Letter5 := chr(0);
                if (Letter>=#1) and (Letter<=TFields26(Arg4).f) then begin
                  Temp5 := TFields27(Arg4).f[ord(Letter)];
                end;
                UpdateScriStac(Temp5, PByte(TFields(Arg4).f)^);
              end;
            end;
          end;
        else
          Num3 := 65533;
          {$I+}writeln(StdOutput, 'Invalid parameter/function'); {$I-}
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
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), GetScriQueu(PByte(Addr)^), PByte(TFields17(
  Arg4).f)^);
          end;
          56: begin
            Num3 := 65436;
          end;
          20001: begin
            Temp5 := GetScriStac(PByte(TFields(Arg4).f)^);
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields17(Arg4).f)^);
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
            UserArea95 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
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
                UpdateMouseDrv2;
              end;
              #1: begin
                UpdateMouseDrv;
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
            UpdateMouseDrv3(ord(Letter), ord(Letter2));
          end;
        end;
      end;
      200..299: begin
        case Num of
          201: begin
            LastKey := 0;                                             { Check the keyboard input. }
            while (LastKey<>13) and ((LastKey<>27) and (FaxCArea12=0)) do begin
              LastKey := ScreSaveGetScreSave;
            end;
            LastKey := 0;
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
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields17(Arg4).f)^);
          end;
          401: begin
            UpdateScriStac(GetScriQueu(PByte(Addr)^), PByte(TFields2(Arg4).f)^);
          end;
          402: begin
            Temp5 := ScriStacGetScriStac(PByte(TFields2(Arg4).f)^);
            if Temp5=#0#0#0#0#0'###STACKEMPTY###' then begin
              Letter5 := chr(0);
            end;
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields17(Arg4).f)^);
          end;
          403: begin
            Temp5 := GetScriQueu(PByte(TFields3(Arg4).f)^);
            if Temp5=#0#0#0#0#0'###QUEUEEMPTY###' then begin
              Letter5 := chr(0);
            end;
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields17(Arg4).f)^);
          end;
          404: begin
            UpdateScriQueu(GetScriQueu(PByte(Addr)^), PByte(TFields3(Arg4).f)^);
          end;
          405: begin
            Temp5 := ScriQueuGetScriQueu(PByte(TFields3(Arg4).f)^);
            if Temp5=#0#0#0#0#0'###QUEUEEMPTY###' then begin
              Letter5 := chr(0);
            end;
            UpdateScriVari(LeadingNumber(GetScriQueu(PByte(Addr)^)), Temp5, PByte(TFields17(Arg4).f)^);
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
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            RunTermEng7;
            ExtPArea27 := Letter;
            with PView(@CnstArea39View[ord(Letter)].a)^ do begin
              EngArea24 := FieldCh;
              ModeArea5 := Letter2;
              ModeArea6 := Total2;
              FaxCArea13 := FieldValue;
              DialArea23 := FieldCount;
              ModeArea7 := FieldValue2;
              ModeArea9 := FieldCh2;
              ModeArea8 := FieldCh3;
              EngArea25 := FieldWord;
              FidoArea10 := FieldWord2;
              FaxCArea14 := FieldValue3;
              FaxCArea15 := FieldValue4;
              FaxCArea16 := FieldValue5;
              EngArea26 := FieldValue6;
              FaxCArea17 := FieldValue7;
              PortMask := FieldValue8;
              ScrArea22 := FieldValue9;
              DialArea22 := FieldValue10;
              FaxCArea18 := FieldValue11;
            end;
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
            Num7 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Value5 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            RunTermEng7;
            EngArea24 := Letter;
            ModeArea5 := Letter2;
            ModeArea6 := Total2;
            FaxCArea13 := 0;
            DialArea23 := ModeArea6;
            ModeArea7 := Value4;
            ModeArea9 := Temp15.f;
            ModeArea8 := Letter3;
            EngArea25 := Temp11;
            FidoArea10 := Num7;
            FaxCArea14 := 0;
            FaxCArea15 := 0;
            FaxCArea16 := 0;
            case Letter3 of
              #1: begin
                FaxCArea15 := 1;
              end;
              #2: begin
                FaxCArea14 := 1;
              end;
              #3: begin
                FaxCArea16 := 1;
              end;
            end;
            EngArea26 := FaxCArea21;
            FaxCArea17 := FaxCArea22;
            PortMask := FaxCArea23;
            DialArea22 := FaxCArea25;
            FaxCArea18 := FaxCArea24;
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
            NewTimerSecs(TFields29(Arg4).f, Total2);
            while not TimerExpired(TFields30(Arg4).f) and ((pos(Temp5, UpdateApmiApmo4(HostLine))=0) and ((FaxCArea12=0)
  and ((LastKey<>301)
    and (HostArea4=0)))) do begin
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
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea102View[ord(Letter)].a=0)) then begin
              assign(ExecArea23View[ord(Letter)].a, Temp5);           { Associate the file with its DOS name. }
              case Letter2 of
                #0: begin
                  reset(ExecArea23View[ord(Letter)].a);
                end;
                #1: begin
                  rewrite(ExecArea23View[ord(Letter)].a);
                end;
                #2: begin
                  append(ExecArea23View[ord(Letter)].a);
                end;
              end;
              DosStatus := ioresult;                                  { Check the file operation. }
              if DosStatus=0 then begin
                CnstArea102View[ord(Letter)].a := 1;
              end;
            end;
          end;
          601: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea102View[ord(Letter)].a<>0)) then begin
              close(ExecArea23View[ord(Letter)].a);
              DosStatus := ioresult;                                  { Check the file operation. }
              if DosStatus=0 then begin
                CnstArea102View[ord(Letter)].a := 0;
              end;
            end;
          end;
          602, 603: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea102View[ord(Letter)].a<>0)) then begin
              while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
                {$I+}write(ExecArea23View[ord(Letter)].a, GetScriQueu(PByte(Addr)^)); {$I-}
              end;
              if Num=603 then begin
                {$I+}writeln(ExecArea23View[ord(Letter)].a); {$I-}
              end;
            end;
          end;
          604: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea102View[ord(Letter)].a<>0)) then begin
              Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
              CostCompGetCostComp5(ExecArea23View2[ord(Letter)], Total2);
              DosStatus := ioresult;                                  { Check the file operation. }
            end;
          end;
          605: begin
            Letter3 := FaxArea8;
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Temp5 := GetScriQueu(PByte(Addr)^);
            Letter2 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Value4 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea102View[ord(Letter)].a=0)) then begin
              assign(CnstArea104View[ord(Letter)].a, Temp5);          { Associate the file with its DOS name. }
              case Letter2 of
                #0: begin
                  reset(CnstArea104View[ord(Letter)].a, 1);
                end;
                #1: begin
                  rewrite(CnstArea104View[ord(Letter)].a, 1);
                end;
                #2: begin
                  reset(CnstArea104View[ord(Letter)].a, 1);
                  { Position the file before the next transfer. }
                  seek(CnstArea104View[ord(Letter)].a, filesize(CnstArea104View[ord(Letter)].a));
                end;
              end;
              DosStatus := ioresult;
              if DosStatus=0 then begin
                CnstArea103View[ord(Letter)].a := 1;
              end;
            end;
            FaxArea8 := Letter3;
          end;
          606: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea103View[ord(Letter)].a<>0)) then begin
              Letter5 := chr(0);
              while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
                Temp5 := Temp5+GetScriQueu(PByte(Addr)^);
              end;
              { Write the buffered data. }
              blockwrite(CnstArea104View[ord(Letter)].a, Temp15.f, ord(Letter5), Temp11);
              DosStatus := ioresult;
              if ord(Letter5)<>Temp11 then begin
                DosStatus := 101;
              end;
            end;
          end;
          607: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea103View[ord(Letter)].a<>0)) then begin
              close(CnstArea104View[ord(Letter)].a);                  { Release the file handle. }
              DosStatus := ioresult;
              if DosStatus=0 then begin
                CnstArea103View[ord(Letter)].a := 0;
              end;
            end;
          end;
          608: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            if (Letter>=#1) and ((Letter<=#4) and (CnstArea103View[ord(Letter)].a<>0)) then begin
              Total2 := LeadingNumber(GetScriQueu(PByte(Addr)^));
              seek(CnstArea104View[ord(Letter)].a, Total2);           { Position the file before the next transfer. }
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
            NewTimerSecs(TFields31(Arg4).f[ord(Letter)], Total2);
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
            StarArea27 := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            TermKeysUpdateTermKeys23(ord(StarArea27));
            TermKeysUpdateTermKeys22;
            SessArea12 := CnstArea90View[ord(StarArea27)].a;
            ClearLoad(CnstArea40View[ord(StarArea27)].a);
          end;
          1001: begin
            while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
              Temp5 := GetScriQueu(PByte(Addr)^);
              for Letter := chr(1) to Letter5 do begin
                EngArea47(Temp23[ord(Letter)]);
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
            if FidoArea8=0 then begin
              PhoneUISetSize;
            end;
            if FidoArea8<>0 then begin
              Letter5 := chr(0);
              while ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' do begin
                Temp5 := Temp5+' '+GetScriQueu(PByte(Addr)^);
              end;
              UserProfUpdateUserProf4(Temp5);
              UserProfUpdateUserProf15(1);
              LogiArea3 := 0;
              SessArea11 := false;
            end;
          end;
        end;
      end;
      1300..1399: begin
        case Num of
          1300: begin
            Letter := char(LeadingNumber(GetScriQueu(PByte(Addr)^)));
            Temp11 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            Num7 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            mem[Temp11: Num7] := byte(Letter);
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
            PortResult := HostArea4;
            HostArea4 := 0;
          end;
        end;
      end;
      1500..1599: begin
        case Num of
          1500: begin
            randomize;
          end;
          1501: begin
            FaxCArea12 := 1;
          end;
          1502: begin
            FaxCArea12 := 1;
            if ScriQueuGetScriQueu(PByte(Addr)^)=#0#0#0#0#0'###QUEUEEMPTY###' then begin
              HostArea4 := 1;
            end else begin
              HostArea4 := LeadingNumber(GetScriQueu(PByte(Addr)^));
            end;
          end;
        end;
      end;
    end;
    if ScriQueuGetScriQueu(PByte(Addr)^)<>#0#0#0#0#0'###QUEUEEMPTY###' then begin
      Num3 := 65533;
    end;
  end;
  UpdateScriQueu2(1, PByte(Addr)^);
  FaxCommGetFaxComm3 := Num3;
end;


function FaxCommReadReset(Arg11: TStr79; Arg3: string; var Arg4): integer;
var
  Num22: word;

begin
  FaxCArea12 := 0;
  FaxCommReadReset := 0;
  assign(TFields14(Arg4), ApmiApmoGetApmiApmo4(Arg11, 'TSC'));        { Associate the file with its DOS name. }
  reset(TFields14(Arg4), 1);
  if ioresult<>0 then begin
    FaxCommReadReset := -1;
  end else begin
    TFields19(Arg4).f := Arg3;
    blockread(TFields14(Arg4), TFields34(Arg4).f, 484, Num22);
    if Num22<>484 then begin
      FaxCommReadReset := -2;
    end else begin
      {$I+}Num22 := filesize(TFields14(Arg4)); {$I-}                  { Get the file length in records. }
      if (Num22+16384<maxavail) and (Num22<32768) then begin
        TFields10(Arg4).f := Num22;
        getmem(TFields11(Arg4).f, Num22);
        if TFields11(Arg4).f<>nil then begin
          blockread(TFields14(Arg4), PByte(TFields11(Arg4).f)^, TFields10(Arg4).f, Num22);
          if TFields10(Arg4).f-484=Num22 then begin
            TFields8(Arg4).f := 1;
            TFields13(Arg4).f := 484;
          end;
        end;
      end;
      TFields17(Arg4).f := new(PObjectView3, InitScriVari(TFields35(Arg4).f));
      FaxCommReadReset := FaxCommGetFaxComm3(484, byte(Arg4));
      UpdateScriVari2(1, PByte(TFields17(Arg4).f)^);
    end;
    close(TFields14(Arg4));                                           { Release the file handle. }
  end;
end;


function FaxCommGetFaxComm4(Arg3: TStr79; Arg4: string): longint;
var
  Addr2: pointer;
  Value14: byte;

begin
end;

end.
