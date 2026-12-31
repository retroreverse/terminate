{ Interrupt/keyboard handlers. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DosUti44;
interface
uses Imports;
procedure GetInteKeyb;
procedure InteKeybGetInteKeyb;
implementation
{$L KEYINT.OBJ}
procedure GetInteKeyb; external;
procedure InteKeybGetInteKeyb; external;
end.
