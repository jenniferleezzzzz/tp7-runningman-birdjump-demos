program Birddrop;

uses crt,ScrnUnit,CurUnit,DeskUnit;

const fg = lightgray; bg = blue;  Timer = 200;

var DosScreen: TScreenRec;
    x,y: integer;

procedure ShowSTAIR(x,y,fg,bg: integer);
begin
  WriteStr(x,y+00,fg,bg,'                                                         I');
  WriteStr(x,y+01,fg,bg,'                                                         I');
  WriteStr(x,y+02,fg,bg,'                                                         I');
  WriteStr(x,y+03,fg,bg,'                                                         I');
  WriteStr(x,y+04,fg,bg,'                                                         I');
  WriteStr(x,y+05,fg,bg,'                                                         I');
  WriteStr(x,y+06,fg,bg,'                                                         I');
  WriteStr(x,y+07,fg,bg,'                                                         I');
  WriteStr(x,y+08,fg,bg,'                                                         I');
  WriteStr(x,y+09,fg,bg,'                                                         I');
  WriteStr(x,y+10,fg,bg,'---                                                   ---I');
  WriteStr(x,y+11,fg,bg,'  I---                                             ---I  I');
  WriteStr(x,y+12,fg,bg,'     I---                                       ---I     I');
  WriteStr(x,y+13,fg,bg,'        I---                                 ---I        I');
  WriteStr(x,y+14,fg,bg,'           I---                           ---I           I');
  WriteStr(x,y+15,fg,bg,'              I---                     ---I              I');
  WriteStr(x,y+16,fg,bg,'                 I---               ---I                 I');
  WriteStr(x,y+17,fg,bg,'                    I---         ---I                    I');
  WriteStr(x,y+18,fg,bg,'                       I---   ---I                       I');
  WriteStr(x,y+19,fg,bg,'__________________________I---I__________________________I');
end;

procedure TwitterLeft(x,y,fg,bg: integer);
begin
  WriteStr(x,y,fg,bg,  '>o)');
  WriteStr(x,y+1,fg,bg,'(_>');
  WriteStr(x,y+2,fg,bg,'---');
end;

procedure TwitterRight(x,y,fg,bg: integer);
begin
  WriteStr(x,y,fg,bg,  '(o<');
  WriteStr(x,y+1,fg,bg,'<_)');
end;

procedure Floor(x,y,fg,bg: integer);
begin
  WriteStr(x,y,fg,bg,  '   ');
  WriteStr(x,y+1,fg,bg,'   ');
  WriteStr(x,y+2,fg,bg,  '---');
end;

procedure Space(x,y,fg,bg: integer);
begin
  WriteStr(x,y,fg,bg,  '   ');
  WriteStr(x,y+1,fg,bg,'   ');
end;

procedure Boom(var x,y: integer; fg,bg: integer);
begin
  WriteStr(x,y,fg,bg,  '\  I  /');
  WriteStr(x,y+1,fg,bg,  '- (o< -');
  WriteStr(x,y+2,fg,bg,'- <_) -');
  WriteStr(x,y+3,fg,bg,'/  I  \');
end;

procedure JumpDown(var x,y: integer; fg,bg: integer);
var i: integer;
begin
  for i := 9 downto 1 do
  begin
    TwitterLeft(x,y,fg,bg);
    delay(Timer);
    Floor(x,y,fg,bg);

    dec(x,3);
    inc(y,1);
    TwitterLeft(x,y,fg,bg);
  end;
end;

procedure JumpUp(var x,y: integer; fg,bg: integer);
var i: integer;
begin
  for i := 1 to 9 do
  begin
    TwitterLeft(x,y,fg,bg);
    delay(Timer);
    Floor(x,y,fg,bg);

    dec(x,3);
    dec(y,1);
    TwitterLeft(x,y,fg,bg);
  end;
end;

procedure FlyRight(var x,y: integer; fg,bg: integer);
var i: integer;
begin
  delay(Timer*2);
  TwitterRight(x,y,fg,bg);
  for i := 1 to 5 do
  begin
    TwitterRight(x,y,fg,bg);
    delay(Timer-150);
    Space(x,y,fg,bg);

    inc(x,5);
    dec(y);
    TwitterRight(x,y,fg,bg);
  end;
end;

procedure DropDown(var x,y: integer; fg,bg: integer);
var i: integer;
begin
  delay(Timer*2);
  for i := 1 to 13 do
  begin
    TwitterRight(x,y,fg,bg);
    delay(Timer-150);
    Space(x,y,fg,bg);

    inc(y);
    TwitterRight(x,y,fg,bg);
  end;
end;

procedure _init;
begin
  SaveScreen(DosScreen);
  CursorOff;
  Desktop(white,bg,#176);
  UI(black,lightgray,'');
  CenterStr(1,'Twitter bird jump, fly and drop, Just4fun.');
  ShowSTAIR(1,2,fg,bg);
  x := 55;
  y := 10;
end;

procedure _run;
const tfg = yellow;
begin
  JumpDown(x,y,tfg,bg);
  JumpUp(x,y,tfg,bg);
  FlyRight(x,y,tfg,bg);
  DropDown(x,y,tfg,bg);
  Boom(x,y,tfg+blink,bg);
end;

procedure _done;
begin
  BottomStr(white,black,lightgray,'Demo done, press >any key< to close...');
  readkey;
  RestoreScreen(DosScreen);
  CursorOn;
end;

begin
  _init;
  _run;
  _done;
end.
