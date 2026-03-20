program RunMan2;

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
  gotoxy(79,y);
  for i := max downto 1 do
  begin
    write(#8,'K');
    delay(200);

    if (i mod 2) = 0 then
      write(#8,' ',#8)
    else
      write(#8,'.',#8);

    if i = 1 then
      write(#8,'Y',#8);
  end;
end;

begin
  CursorOff;
  clrscr;
  gotoxy(20,25); write('Running Man 2 - MJ Moonwalk ("Yeah" version)');
  Run(13,70);
  readkey;
  CursorOn;
end.
