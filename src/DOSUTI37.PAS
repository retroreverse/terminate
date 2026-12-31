{ Terminal data tables. }

program DosUti37;
uses TTypes, TermVars, Dos, TermCnst;
var p: pointer;
begin
  WriteLn; p := @MainArea; p := @SwapBytes; p := @DiskArea15; p := @DosError; p := @Exec
end.
