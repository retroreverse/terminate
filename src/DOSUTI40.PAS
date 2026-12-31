{ CPU detection. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DosUti40;
interface
uses Imports;
procedure CpuProbeClearBuffer2;
implementation
{$L CPUTYPE.OBJ}
procedure CpuProbeClearBuffer2; external;
end.
