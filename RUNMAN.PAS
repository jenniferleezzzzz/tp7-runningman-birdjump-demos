program RunMan;

uses crt,CurUnit;

procedure Run(y,max: integer);
var i: integer;
begin
  if max > 80 then
    max := 79;
  if y = 1 then
    y := 2;
  if y = 25 then
    y := 24;
  gotoxy(1,y);
  for i := 1 to max do
  begin
    write('R');
    delay(100);
    write(#8);
    if (i mod 2) = 0 then
      write(' ')
    else
      write('.');
    if i = max then
      write('Y');
  end;
end;

begin
  CursorOff;
  clrscr;
  gotoxy(20,25); write('Running Man (original "Yeah" version)');
  Run(13,70);
  readkey;
  CursorOn;
end.
