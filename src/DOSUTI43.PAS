{ Swap to EMS, XMS or disk while the child runs. }
{$A-,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DosUti43;
interface
uses Imports;
procedure SwapAndExec;
procedure SetSwapMessages;
procedure EmsInstalled;
procedure EmsPageFrame;
procedure AllocEmsPages;
procedure ExecSwapUpdateExecSwap12;
implementation
{$L EXECSWAP.OBJ}
procedure SwapAndExec; external;
procedure SetSwapMessages; external;
procedure EmsInstalled; external;
procedure EmsPageFrame; external;
procedure AllocEmsPages; external;
procedure ExecSwapUpdateExecSwap12; external;
procedure LinearAddress; near; external;
end.
