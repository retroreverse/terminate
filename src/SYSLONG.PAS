{ Long integer arithmetic for the 8086. }
{$O-,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}

unit SYSLONG;
interface
procedure LongMul;
procedure LongDiv;
procedure LongShr;
procedure LongShl;
implementation
{$F-}
{ Leave state unchanged; this entry has an empty body. }
procedure HaltError;
begin
end;
{$F+}
{$L SYSLONG}
procedure LongMul; external;
procedure LongDiv; external;
procedure LongShr; external;
procedure LongShl; external;
end.
