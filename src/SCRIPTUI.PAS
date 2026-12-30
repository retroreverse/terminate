{ Script engine: run and QuickLearn. }
{$O+,F+,S-,R-,Q-,I-,V-,B-,X+,G-,A+,D-,L-,N-,E-,P-,T-}
unit ScriptUI;
interface
uses TTypes;
procedure ReportScriptUIMenu;
implementation
uses Dos, Overlay, TermCnst, TermVars, Dialogs, TermUtil;
{ Report script u i menu. }
procedure ReportScriptUIMenu;
var
  Val: byte;
  Val2: byte absolute Val;
begin
  Val2 := ShowDialogs5('Scripts menu', 'Run', 'Debug', 'Edit', 'PreSCRIPTion', 0, 1);
  if Val2=0 then begin
    exit;
  end;
  if Val2=4 then begin
    ShowErrorMessage('The script language PreSCRIPTion is not included yet', 1);
  end else begin
    ShowErrorMessage('Scripts not ready yet', 1);
  end;
end;
end.
