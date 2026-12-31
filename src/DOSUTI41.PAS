{ Text display, keyboard and screen windows. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DosUti41;
interface
uses Imports;
procedure UpdateOpCrt;
procedure UpdateOpCrt2;
procedure UpdateOpCrt3;
procedure OpCrtUpdateOpCrt34;
procedure UpdateOpCrt4;
procedure UpdateOpCrt5;
procedure UpdateOpCrt6;
procedure UpdateOpCrt7;
procedure UpdateOpCrt8;
procedure UpdateOpCrt9;
procedure UpdateOpCrt10;
procedure UpdateOpCrt11;
procedure UpdateOpCrt12;
procedure UpdateOpCrt13;
implementation
{$L CRTA.OBJ}
{ Leave state unchanged; this entry has an empty body. }
procedure ExitOpCrt; near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure GetAdapterType; near;
begin end;
{ Leave state unchanged; this entry has an empty body. }
procedure FlushScreen; near;
begin end;
procedure UpdateOpCrt; external;
procedure UpdateOpCrt2; external;
procedure UpdateOpCrt3; external;
procedure OpCrtUpdateOpCrt34; external;
procedure UpdateOpCrt4; external;
procedure UpdateOpCrt5; external;
procedure UpdateOpCrt6; external;
procedure UpdateOpCrt7; external;
procedure UpdateOpCrt8; external;
procedure UpdateOpCrt9; external;
procedure UpdateOpCrt10; external;
procedure UpdateOpCrt11; external;
procedure UpdateOpCrt12; external;
procedure UpdateOpCrt13; external;
procedure OpCrtUpdateOpCrt35; near; external;
end.
