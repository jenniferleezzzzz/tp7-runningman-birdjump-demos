program RunMan3;

uses crt,CurUnit;

procedure DrawFloor(x,y,Len,color: integer; c: char);
var i: integer;
begin
  textcolor(color);
  gotoxy(x,y);
  write('[');
  for i := 1 to Len do
    write(c);
  textcolor(lightgray);
end;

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
      write(#8,'.',#8)
    else
      write(#8,'_',#8);
  end;
end;

begin
  CursorOff;
  clrscr;
  gotoxy(20,25); write('Running Man 3 - MJ Moonwalk ("Disappered" vesion) ');
  DrawFloor(8,13,68,white,'_');
  Run(13,70);
  gotoxy(1,13);
  write('Gone?');
  readkey;
  CursorOn;
end.
