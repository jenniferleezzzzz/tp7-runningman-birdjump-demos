program Birdjump;

uses crt,ScrnUnit,CurUnit,DeskUnit;

const fg = lightgray; bg = blue;  Timer = 400;

var DosScreen: TScreenRec;
    x,y: integer;

procedure ShowSTAIR(x,y,fg,bg: integer);
begin
  WriteStr(x,y+00,fg,bg,'                                                         I');
  WriteStr(x,y+01,fg,bg,'                                                         I');
  WriteStr(x,y+02,fg,bg,'                                                         I');
  WriteStr(x,y+03,fg,bg,'                                                         I');
  WriteStr(x,y+04,fg,bg,'                                                         I');
  WriteStr(x,y+05,fg,bg,'---                                                   ---I');
  WriteStr(x,y+06,fg,bg,'  I---                                             ---I  I');
  WriteStr(x,y+07,fg,bg,'     I---                                       ---I     I');
  WriteStr(x,y+08,fg,bg,'        I---                                 ---I        I');
  WriteStr(x,y+09,fg,bg,'           I---                           ---I           I');
  WriteStr(x,y+10,fg,bg,'              I---                     ---I              I');
  WriteStr(x,y+11,fg,bg,'                 I---               ---I                 I');
  WriteStr(x,y+12,fg,bg,'                    I---         ---I                    I');
  WriteStr(x,y+13,fg,bg,'                       I---   ---I                       I');
  WriteStr(x,y+14,fg,bg,'__________________________I---I__________________________I');
end;

procedure Twitter(x,y,fg,bg: integer);
begin
  WriteStr(x,y,fg,bg,  '>o)');
  WriteStr(x,y+1,fg,bg,'(_>');
  WriteStr(x,y+2,fg,bg,'---');
end;

procedure Floor(x,y,fg,bg: integer);
begin
  WriteStr(x,y,fg,bg,  '   ');
  WriteStr(x,y+1,fg,bg,'   ');
  WriteStr(x,y+2,fg,bg,'---');
end;

procedure JumpDown(var x,y: integer; fg,bg: integer);
var i: integer;
begin
  for i := 9 downto 1 do
  begin
    Twitter(x,y,fg,bg);
    delay(Timer);
    Floor(x,y,fg,bg);

    dec(x,3);
    inc(y,1);
    Twitter(x,y,fg,bg);
  end;
end;

procedure JumpUp(x,y,fg,bg: integer);
var i: integer;
begin
  for i := 1 to 9 do
  begin
    Twitter(x,y,fg,bg);
    delay(Timer);
    Floor(x,y,fg,bg);

    dec(x,3);
    dec(y,1);
    Twitter(x,y,fg,bg);
  end;
end;

procedure _init;
begin
  SaveScreen(DosScreen);
  CursorOff;
  Desktop(lightgray,bg,#176);
  UI(black,lightgray,'');
  CenterStr(1,'Twitter bird jump');
  ShowSTAIR(1,2,fg,bg);
  x := 55;
  y := 5;
end;

procedure _run;
const tfg = yellow;
begin
  JumpDown(x,y,tfg,bg);
  JumpUp(x,y,tfg,bg);
end;

procedure _done;
begin
  readkey;
  RestoreScreen(DosScreen);
  CursorOn;
end;

begin
  _init;
  _run;
  _done;
end.
