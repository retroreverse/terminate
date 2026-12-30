{ Long integer routines. }
program DosUti36;

{$F-} procedure HaltError; begin end;
{$L SysLong.OBJ}
{$F+}
procedure MoveRecord; external;
procedure LongMul; external;
procedure LongDiv; external;
procedure LongShr; external;
procedure LongShl; external;
begin
  MoveRecord; LongMul; LongDiv; LongShr; LongShl;
end.
