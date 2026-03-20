program Runman4;

uses crt,CurUnit;

procedure MakeStone;
var i: integer;
begin
  gotoxy(1,13);
  for i := 1 to 79 do
    if (i mod 10) = 0 then
      write('o')
    else
      write(' ');
end;

procedure Run(HowManyTime: integer);
var i: integer;
begin
  gotoxy(1,13);
  for i := 1 to HowManyTime do
  begin
    write('R');
    delay(90);
    if (i mod 10) = 0 then
    begin
      textcolor(white+blink);
      write(#8,'o');
      textcolor(lightgray);
      delay(100);
      write(#8,'o');
    end
    else
    begin
      write(#8,' ');
    end;
    if i = HowManyTime then
      write('Oouch !');
  end;
end;

procedure welcome;
begin
  gotoxy(20,25);
  write('Welcome to Running Man 4 - Kicked by a stone');
end;

begin
  CursorOff;
  clrscr;
  MakeStone;
  Welcome;
  Run(72);
  readkey;
  CursorOn;
end.
