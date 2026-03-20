program RunmanXX_Jump;

uses crt,curunit;

const
  stone  = #254;
  floor  = '_';
  player = 'R';
  start_point = 13;

procedure MakeStone;
var i: integer;
begin
  gotoxy(1, 13);
  for i := 1 to 79 do
    if (i mod 10) = 0 then
      write(stone)
    else
      write(floor);
end;

procedure Run(HowManyTime: integer);
const space = ' ';
var
  i,y, airTime: integer;
begin
  y := 13;
  airTime := 0;

  gotoxy(1,13);
  for i := 1 to HowManyTime do
  begin                 { every 9 rowp }
    if (airTime = 0) and ((i + 1) mod 10 = 0) then
      airTime := 4;

    case airTime of
      4: y := 12; { goto row 12, up 1 line }
      3: y := 11; { goto row 11, up 2 line }
      2: y := 11; { goto row 11, up 2 line }
      1: y := 12; { goto row 12, up 1 line }
      0: y := 13; { goto row 13, back to start_point }
    end;

    if airTime > 0 then
      dec(airTime);

    gotoxy(i, y);
    textcolor(yellow);
    write(player);
    textcolor(lightgray);
    delay(90);

    gotoxy(i, y);
    if y = start_point then
    begin
      if (i mod 10 = 0) then
        write(stone)
      else
        write(floor);
    end
    else
       write(space);

    if i = HowManyTime then
    begin
      gotoxy(i + 1, start_point);
      textcolor(white + blink);
      write(' Yeah! ');
      textcolor(lightgray);
    end;
  end;
end;

begin
  clrscr;
  cursoroff;
  MakeStone;
  gotoxy(25, 25);
  write('RunmanXX: Smooth Parabolic Jump');

  Run(72);

  readkey;
  cursoron;
end.
