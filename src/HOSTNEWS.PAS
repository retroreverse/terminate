{ Host News routines. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit HostNews;
interface
uses Imports;
procedure UpdateHostNews;
procedure HostNewsSetReset;
implementation

{ Write "HeadLine News". }
procedure UpdateHostNews;
var
  Temp: TByteArray256;  { temp }
  Temp2: TByteArray256;  { temp2 }
  Temp3: TByteArray256;  { temp3 }
  Temp4: string;  { temp4 }
  Temp5: string;  { temp5 }
  Temp6: string;  { temp6 }
  Temp7: string;  { temp7 }
  Temp8: string;  { temp8 }
  Num: word;
  Temp9: text absolute Temp;
  Temp10: text absolute Temp3;
  Temp11: TFields absolute Temp3;
  Temp12: text absolute Temp2;
  Temp13: TFields absolute Temp2;
  Value: byte absolute Temp4;
  Value2: byte absolute Temp5;
  Value3: byte absolute Temp6;
  Value4: byte absolute Temp7;
  Value5: byte absolute Temp8;
  Value6: byte absolute Num;

  { Write "HeadLine News". }
  function HostNewsWriteClose(Arg5: string; Arg6: byte): string;
  var
    Value7: byte;
    ArgView: byte absolute Arg5;
    ArgView2: TByteArray256 absolute Arg5;

  begin
    Num := 1;
    while ArgView>Num do begin
      if (ArgView2[Num]=37) and (ArgView2[Num+1] in [48..57]) then begin
        Value7 := LeadingNumber(copy(Arg5, Num+1, 3));                { Extract the required part of the string. }
        delete(Arg5, Num, 4);
        if Arg6<>0 then begin
          insert(FormCounGetFormCoun(Value7), Arg5, Num);
        end;
      end;
      inc(Num);
    end;
    HostNewsWriteClose := Arg5;
  end;


begin
  StartClock(6);                                                      { Mark the start of the interval. }
  assign(Temp9, HostArea29+'NEWS.TXT');
  reset(Temp9);
  if ioresult=0 then begin
    assign(Temp10, HostArea29+'NEWS.ANS');
    erase(Temp11);
    if ioresult<>0 then begin
    end;
    rewrite(Temp10);
    if ioresult=0 then begin
      assign(Temp12, HostArea29+'NEWS.ASC');                          { Associate the file with its DOS name. }
      erase(Temp13);
      if ioresult<>0 then begin
      end;
      rewrite(Temp12);
      if ioresult=0 then begin
        TermKeysUpdateTermKeys18('Compiling news file');
        writeln(Temp10,
    #27'[40m'#27'[2J'#27'[0m  ммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм'#27'[1;30mм');
        writeln(Temp10,
    #27'[0m  л'#27'[1mлллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллл'#27'[30mл');
        writeln(Temp10,                                               { Finish the output line. }
    #27'[0m  л'#27'[1mлллллллллллл'#27'[47m  '#27'[0;30;47m       The Terminate News Generator      '+
'    '#27'[1;37;40mллллллллллллл'#27'[30mл');
        writeln(Temp10,
    #27'[0m  л'#27'[1mлллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллл'#27'[30mл');
        writeln(Temp10, '  пппппппппппппппппппппппппппппппппппппппппппппппппппппппппппппппппппппппппп');
        writeln(Temp10, #27'[29C'#27'[0;1;33mHeadLine News');
        writeln(Temp10, #27'[29C'#27'[36mФ'#27'[0;36mФ'#27'[1;34mФ'#27'[0;34mФФФФФФФ'#27'[1mФ'#27'[0;36mФ'#27'[1mФ');
        writeln(Temp12, #12#13#10'  м                                                                        м');
        writeln(Temp12, '  лллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллл');
        { Finish the output line. }
        writeln(Temp12, '  лл  лллллллл          The Terminate News Generator            лллллллл  лл');
        writeln(Temp12, '  лллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллллл');
        writeln(Temp12, '  п                                                                        п');
        writeln(Temp12, '                              HeadLine News');
        writeln(Temp12, '                              ФФФФФФФФФФФФФ');
        while not eof(Temp9) do begin
          Value := 0;
          Value2 := 0;
          Value3 := 0;
          Value4 := 0;
          Value5 := 0;
          readln(Temp9, Temp5);                                       { Read through the end of the line. }
          readln(Temp9, Temp6);
          if (Value2<>0) and (Value3<>0) then begin
            Temp5 := PadRight(Temp5, 6);
            while not eof(Temp9) and (pos('/***/', Temp4)=0) do begin
              readln(Temp9, Temp4);
            end;
            if not eof(Temp9) then begin
              readln(Temp9, Temp7);
              readln(Temp9, Temp8);
            end;
            Value := 0;
            { Check for the end of the file. }
            while not eof(Temp9) and (pos('/***/', Temp4)=0) do begin
              readln(Temp9, Temp4);
            end;
            if Value4=0 then begin
              Temp4 := Temp5+' - '+Temp6;
            end else begin
              Temp4 := PadRight(Temp5+' - '+Temp6, 38)+' '+Temp7+' - '+Temp8;
            end;
            writeln(Temp12, Temp4);
            if Value4<>0 then begin
              insert(#27'[0;36m', Temp4, 46);                         { Insert the text at the requested position. }
              insert(#27'[0;1;36m', Temp4, 39);
            end;
            insert(#27'[0;36m', Temp4, 7);
            insert(#27'[0;1;36m', Temp4, 1);
            writeln(Temp10, Temp4);
          end;
        end;
        writeln(Temp12, #13#10#13#10#13#10#13#10);
        writeln(Temp10, #13#10#13#10#13#10#13#10);
        if ioresult=0 then begin                                      { Check the file operation. }
        end;
        close(Temp9);
        if ioresult=0 then begin
        end;
        reset(Temp9);
        if ioresult=0 then begin
        end;
        while not eof(Temp9) do begin
          Value := 0;
          Value2 := 0;
          Value3 := 0;
          readln(Temp9, Temp5);                                       { Read through the end of the line. }
          readln(Temp9, Temp6);
          if (Value2<>0) and (Value3<>0) then begin
            Temp4 := Temp5+' - '+Temp6;
            Num := Value;
            writeln(Temp12, Temp4);
            writeln(Temp12, RepeatChar(196, Value6)+#10);
            insert(#27'[0;32m', Temp4, 7);
            insert(#27'[0;1;32m', Temp4, 1);
            writeln(Temp10, Temp4);
            { Finish the output line. }
            writeln(Temp10, #27'[36mФ'#27'[0;36mФ'#27'[1;34mФ'#27'[0;34m'+RepeatChar(196, Num-6)+
    #27'[1mФ'#27'[0;36mФ'#27'[1mФ'#27'[0;37m');
            readln(Temp9, Temp4);
            while not eof(Temp9) and (pos('/***/', Temp4)=0) do begin
              writeln(Temp12, HostNewsWriteClose(Temp4, 0));
              writeln(Temp10, HostNewsWriteClose(Temp4, 1));
              readln(Temp9, Temp4);
            end;
          end;
        end;
        if ioresult=0 then begin                                      { Check the file operation. }
        end;
        close(Temp9);
        {$I+}close(Temp10); {$I-}
        {$I+}close(Temp12); {$I-}
        if ioresult=0 then begin
        end;
        FindFirst(HostArea29+'NEWS.TXT', 32, PbSeArea408);
        reset(Temp10);
        SetFTime(Temp3, HostArea104);
        {$I+}close(Temp10); {$I-}
        reset(Temp12);                                                { Open an existing file. }
        SetFTime(Temp2, HostArea104);
        close(Temp12);
        NodeArea8 := ioresult;
        while ElapsedSecs(6)<1 do begin
        end;
        CloseWindow;
      end;
    end;
  end;
end;


{ Associate a path with Temp16. }
procedure HostNewsSetReset;
var
  Value8: byte;
  Temp14: TByteArray1;  { temp14 }
  Total: longint;  { argument to GetFTime }
  Total2: longint;  { total2 }
  Total3: longint;  { total3 }
  Temp15: TByteArray128;  { argument to GetFTime }
  Temp16: TFields absolute Temp15;  { file used by HostNewsSetReset }

begin
  assign(Temp16, HostArea29+'NEWS.TXT');                              { Associate the file with its DOS name. }
  reset(Temp16, 128);
  if ioresult=0 then begin
    GetFTime(Temp15, Total);
    if ioresult<>0 then begin
    end;
    close(Temp16);
    if ioresult=0 then begin
      Value8 := 0;
      if not GetFaxTabl(HostArea29+'NEWS.ANS') or not GetFaxTabl(HostArea29+'NEWS.ASC') then begin
        Value8 := 1;
      end;
      if Value8=0 then begin
        FindFirst(HostArea29+'NEWS.ANS', 32, PbSeArea408);            { Start the directory search. }
        Total3 := HostArea104;
        FindFirst(HostArea29+'NEWS.ASC', 32, PbSeArea408);
        Total2 := HostArea104;
        if (Total3<>Total) or (Total2<>Total) then begin
          Value8 := 1;
        end;
      end;
      if Value8<>0 then begin
        UpdateHostNews;
      end;
    end;
  end;
end;

end.
