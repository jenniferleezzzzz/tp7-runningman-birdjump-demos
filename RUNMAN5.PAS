program Runman5;

uses crt,CurUnit;

const stone = #254;  floor = '_';

procedure MakeStone;
var i: integer;
begin
  gotoxy(1,13);
  for i := 1 to 79 do
    if (i mod 10) = 0 then
      write(stone)
    else
      write(floor);
end;

procedure Ahh(i: integer);
var x,y: integer;
begin
  x := wherex;
  y := wherey;

  gotoxy(i-2,y-1);
  write('Aah!');
  delay(300);

  gotoxy(i-2,y-1);
  write(' ':6);
  gotoxy(x,y);
  delay(100);

  gotoxy(i-2,y-1);
  write('Aah!');
  delay(100);

  gotoxy(i-2,y-1);
  write(' ':6);
  gotoxy(x,y);
  delay(100);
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
      write(#8,'R');
      delay(500);

      textcolor(lightgray);
      write(#8,stone);
      Ahh(i);
    end
    else
    begin
      write(#8,floor);
    end;
    if i = HowManyTime then
    begin
      textcolor(yellow+blink);
      write(' Ouch !');
    end;
  end;
end;

procedure welcome;
begin
  gotoxy(20,25);
  write('Welcome to Running Man 5 - Kick stone, get hurt');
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
