{ Inline communications services. }
{$A-}
unit DosUti32;
interface
uses TTypes, TermVars, Dos, TermCnst;
function FlagIsSet(Flags, FlagMask: Word): Byte;
  inline($5A/$58/$21/$D0/$74/$02/$B0/$01);
procedure SetFlag(var Flags: Word; FlagMask: Word);
  inline($58/$5F/$07/$26/$09/$05);
procedure ClearFlag(var Flags: Word; FlagMask: Word);
  inline($58/$5F/$07/$F7/$D0/$26/$21/$05);
function LongId(L: Longint): Longint;
  inline($58/$5A);
function ToChar(C: Byte): Byte;
  inline($58/$05/$20/$00);
function UnChar(C: Byte): Byte;
  inline($58/$2D/$20/$00);
function SetHi(C: Byte): Byte;
  inline($58/$0D/$80/$00);
function Ctl(C: Byte): Byte;
  inline($58/$35/$40/$00);
function HiBitB(C: Byte): Byte;
  inline($58/$A9/$80/$00/$75/$06/$B8/$00/$00/$E9/$03/$00/$B8/$01/$00);
function IsCtlB(C: Byte): Byte;
  inline(
  $58/$25/$7F/$00/$3D/$20/$00/$7D/$06/$B8/$01/$00/$E9/$0E/$00/$3D/$7F/$00/$75/$06/$B8/$01/$00/$E9/$03/$00/$B8/$00/$00);
function LoCaseB(C: Byte): Byte;
  inline($58/$3C/$41/$72/$06/$3C/$5A/$77/$02/$0C/$20);
function Inc64(W: Word): Word;
  inline($58/$40/$25/$3F/$00);
function UpdateCrc32(CurByte: Byte; CurCrc: Longint): Longint;
  inline($5B/$5A/$59/$52/$53/$31/$CB/$30/$FF/$D1/$E3/$D1/$E3/$03/$1E/>AsynArea105/
         $8B/$07/$8B/$4F/$02/$5B/$5A/$51/$B9/$08/$00/$D1/$EA/$D1/$DB/$E2/$FA/
         $81/$E2/$FF/$00/$59/$31/$D8/$89/$CB/$31/$DA);
function XmsMove(P: Pointer): Byte;
  inline($8C/$D8/$8E/$C0/$5E/$1F/$50/$B4/$0B/$26/$FF/$1E/>ExecArea28/$1F/$A9/$01/$00/$75/$04/$88/$D8/$EB/$02/$30/$C0);
procedure IntOff; inline($9C/$FA);
procedure IntOn; inline($9D);
implementation
end.
