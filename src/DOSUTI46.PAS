{ Mouse cursor and event handling. }
{$A+,B-,D-,E-,F+,G-,I-,L-,N-,O+,P-,Q-,R-,S-,T-,V-,X+,Y-}
unit DosUti46;
interface
uses Imports;
procedure ResetMouse;
procedure ShowPointer;
procedure HidePointer;
procedure SetMouseWindow;
procedure SetMouseHandler;
procedure GetMouseDrv5;
procedure GetMouseDrv6;
procedure UpdateMouseDrv3;
procedure GetMouseDrv4;
implementation
{$L STRCASE.OBJ}
procedure ResetMouse; external;
procedure ShowPointer; external;
procedure HidePointer; external;
procedure SetMouseWindow; external;
procedure SetMouseHandler; external;
procedure GetMouseDrv5; external;
procedure GetMouseDrv6; external;
procedure UpdateMouseDrv3; external;
procedure GetMouseDrv4; external;
end.
