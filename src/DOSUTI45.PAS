{ APMISC/APMODEM resident part. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DosUti45;
interface
uses Imports;
procedure UpdateApmiApmo2;
procedure UpdateApmiApmo3;
procedure UpdateApmiApmo4;
procedure ApmiApmoUpdateApmiApmo4;
implementation
{$L MISCA.OBJ}
procedure UpdateApmiApmo2; external;
procedure UpdateApmiApmo3; external;
procedure UpdateApmiApmo4; external;
procedure ApmiApmoUpdateApmiApmo4; external;
procedure ApmiApmoUpdateApmiApmo3; near; external;
end.
