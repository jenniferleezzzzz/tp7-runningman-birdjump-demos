program XRunman;

uses crt, CurUnit, ScrnUnit, DeskUnit;

procedure Execute;
const RunTime = 90;
var
  DosScreen: TScreenRec;

  procedure _Init;
  begin
    SaveScreen(DosScreen);
    CursorOff;
    ClrScreen;
    BottomStr(yellow, lightgray, blue, ' Press >any key< to break...');
    textcolor(lightgray);
    textbackground(black);
  end;

  procedure _Run;

    function RunForward(y, max: integer): boolean;
    var i: integer;
    begin
      RunForward := false;
      gotoxy(1, y);
      textcolor(white);
      for i := 1 to max do
      begin
        write('R');
        delay(RunTime);
        write(#8);
        if (i mod 2) = 0 then
          write(' ')
        else
          write('.');

        if KeyPressed then
        begin
          RunForward := true;
          exit;
        end;
      end;
    end;

    function RunBackward(y, max: integer): boolean;
    var i: integer;
    begin
      RunBackward := false;
      gotoxy(79, y);
      textcolor(yellow);
      for i := max downto 1 do
      begin
        write(#8, 'K');
        delay(RunTime);

        if (i mod 2) = 0 then
          write(#8, ' ', #8)
        else
          write(#8, '*', #8);

        if KeyPressed then
        begin
          RunBackward := true;
          exit;
        end;
      end;
    end;

  begin
    while true do
    begin
      if RunForward(13, 79) then
        break;
      if RunBackward(13, 79) then
        break;
    end;
    while KeyPressed do
      ReadKey;
  end;

  procedure _Done;
  begin
    RestoreScreen(DosScreen);
    CursorOn;
  end;

begin
  _Init;
  _Run;
  _Done;
end;

begin
  Execute;
end.
