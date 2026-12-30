{ Interrupt-driven serial communications. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DosUti47;
interface
uses Imports;
procedure ApUartUpdateApUart18;
procedure ApUartUpdateApUart19;
procedure ApUartUpdateApUart20;
procedure ApUartUpdateApUart21;
procedure UartIntOne;
procedure UartIntTwo;
procedure UartIntThree;
procedure UartIntFour;
implementation
{$L UARTISR.OBJ}
procedure ApUartUpdateApUart18; external;
procedure ApUartUpdateApUart19; external;
procedure ApUartUpdateApUart20; external;
procedure ApUartUpdateApUart21; external;
procedure UartIntOne; external;
procedure UartIntTwo; external;
procedure UartIntThree; external;
procedure UartIntFour; external;
procedure RunApUart; near; external;
procedure ProcessApUart; near; external;
end.
