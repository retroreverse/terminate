{ Long integer arithmetic for the 8086. }
{$O-,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}

unit SysLong;
interface
procedure LongMul;
procedure LongDiv;
procedure LongShr;
procedure LongShl;
implementation
{$F-}
{ Halt error. }
procedure HaltError;
begin
end;
{$F+}
{$L SysLong}
procedure LongMul; external;
procedure LongDiv; external;
procedure LongShr; external;
procedure LongShl; external;
end.
