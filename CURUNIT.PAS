unit CurUnit;

interface

uses dos;

procedure CursorOff;
procedure CursorOn;

implementation

procedure CursorOff;
var regs: registers;
begin
  regs.ah := $01;
  regs.ch := $20;
  regs.cl := $00;
  intr($10,regs);
end;

procedure CursorOn;
var regs: registers;
begin
  regs.ah := $01;
  regs.ch := $06;
  regs.cl := $07;
  intr($10,regs);
end;

end.
