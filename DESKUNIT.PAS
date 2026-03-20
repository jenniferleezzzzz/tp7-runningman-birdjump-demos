unit DeskUnit;

interface

uses
  crt,CurUnit;

var
  DeskFg: integer; { Desktop foreground color }
  DeskBg: integer; { Desktop background color }
  DeskChar: char;  { Desktop ascii char       }

procedure Desktop(fg,bg: integer; ascii: Char);
procedure UI(fg,bg: integer; Title: string);
procedure WriteStr(x,y,fg,bg: integer; s: string);
{ For centerlize WriteStr, use WriteStr((80-40) div 2,y,fg,bg,s}

procedure CenterStr(y: integer; msg: string);
procedure Color(fg,bg: integer);
procedure ClrScreen;
procedure BottomStr(HiliteColor,NormalColor,BarColor: integer; msg: string);

function Color2Str(c: integer): string;
procedure Fill(x,y,w,h,fg,bg: integer; c: char);

implementation

procedure Desktop(fg,bg: Integer; ascii: Char);
var
  i,y: integer;
  s: string;
begin
  if ascii <> #0 then  { Updated:if ascii set to #0 then do noting }
  begin
    DeskFg := fg;
    DeskBg := bg;
    DeskChar := ascii;
    s := '';
    y := 2;
    for i := 1 to 80 do
      s := s + ascii;
    textcolor(fg);
    textbackground(bg);
    for i := 1 to 23 do
    begin
      gotoxy(1,y);
      write(s);
      inc(y);
    end;
  end;
end;

procedure WriteStr(x,y,fg,bg: integer; s: string);
begin
  textcolor(fg);
  textbackground(bg);
  gotoxy(x,y);
  write(s);
end;

procedure UI(fg,bg: integer; Title: string);
begin
  WriteStr(1,1,fg,bg,'');
  clreol;
  WriteStr(1,25,fg,bg,'');
  clreol;
  if title <> '' then
  begin
    if length(title) > 78 then
      title := copy(title,1,78);
    gotoxy(2,25);
    write(title);
  end;
  gotoxy(1,1);
end;

procedure CenterStr(y: integer; msg: string);
var
  x: integer;
begin
  if msg <> '' then
  begin
    x := (80 - Length(msg)) div 2 + 1;

    if x < 1 then
      x := 1;

    GotoXY(x, y);
    Write(msg);
  end;
end;

procedure Color(fg,bg: integer);
begin
  textColor(fg);
  textbackground(bg);
end;

procedure ClrScreen;
begin
  Color(lightgray,black);
  clrscr;
end;

procedure BottomStr(HiliteColor,NormalColor,BarColor: integer; msg: string);
var
  i: integer;
begin
  gotoxy(1,25);
  textcolor(HiliteColor);
  textbackground(BarColor);
  clreol;
  textcolor(NormalColor);
  for i := 1 to length(msg) do
  begin
    if msg[i] = '>' then
      textcolor(HiliteColor)
    else if msg[i] = '<' then
      textcolor(NormalColor)
    else
      write(msg[i]);
  end;
end;

function Color2Str(c: integer): string;
const
  cs: array [0..15] of string[12] = (
    'Black', 'Blue', 'Green', 'Cyan',
    'Red', 'Magenta', 'Brown', 'LightGray',
    'DarkGray', 'LightBlue', 'LightGreen', 'LightCyan',
    'LightRed', 'LightMagenta', 'Yellow', 'White'
  );
begin
  if c in [0..15] then
    Color2Str := cs[c]
  else
    Color2Str := '';
end;

procedure Fill(x,y,w,h,fg,bg: integer; c: char);
var
  i,r: integer;
  s: string;
begin
  s := '';
  r := y;
  for i := 1 to w do
    s := s + c;
  textcolor(fg);
  textbackground(bg);
  for i := 1 to h do
  begin
    gotoxy(x,r);
    write(s);
    inc(r);
  end;
end;

begin
  DeskFg := lightgray;
  DeskBg := black;
  DeskChar := ' ';
end.
