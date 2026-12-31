{ Bit/CRC primitives. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DosUti38;
interface
uses Imports;
procedure BitCrcUpdateBitCrc4;
implementation
{$L BITA.OBJ}
procedure BitCrcUpdateBitCrc4; external;
procedure BitCrcUpdateBitCrc2; near; external;
end.
