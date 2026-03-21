{$M 16384,0,0}
program DemoMenu;

uses crt,dos,CurUnit,ScrnUnit,DeskUnit,OPullMnu;

var DosScreen: TScreenRec;
    m: TPullMenuObj;

{$i bigmon.inc}
{$i twitter.inc}

procedure Init;
begin
  SaveScreen(DosScreen);
  CursorOff;
  clrscr;
  ShowBigmon(1,2,lightgray,black);
  m.Init;
  m.SetCol(30);
  m.SetRow(6);
  m.SetBrightFg(black);
  m.SetNormalFg(lightgray);
  m.SetNormalBg(black);
  m.SetHiliteBarBg(lightgray);
  m.AddItem(' Runningman   ');
  m.AddItem(' Runningman 2  ');
  m.AddItem(' Runningman 3  ');
  m.AddItem(' Runningman 4  ');
  m.AddItem(' Runningman 4X ');
  m.AddItem(' Runningman 5  ');
  m.AddItem(' Runningman 6  ');
  m.AddItem(' Runningman xx ');
  m.AddItem(' Runningman xD ');
  m.AddItem(' BirdJump      ');
  m.AddItem(' BirdDrop      ');
  m.AddItem(' XRunman       ');
  CenterStr(m.GetRow-3,'Runningman & Birdjump demo       ');
  ShowTwitter(54,16,white,blue);
end;

procedure Run;
var Quit: boolean;
    Sel: integer;

  procedure Execute(Filename: string);
  var RecentScreen: TScreenRec;
  begin
    if Filename <> '' then
    begin
      Filename := Filename+'.exe';
      SaveScreen(RecentScreen);
      SwapVectors;
      Exec(Filename,'');
      SwapVectors;
      RestoreScreen(RecentScreen);
      CursorOff;
    end;
  end;

begin
  m.Show;
  WriteStr(33,19,white,black,'<Esc> exit');
  Quit := false;
  repeat
    Sel := m.Run;
    case Sel of
       0 : Quit := true; { esc }
       1 : Execute('Runman');
       2 : Execute('Runman2');
       3 : Execute('Runman3');
       4 : Execute('Runman4');
       5 : Execute('Runman4x');
       6 : Execute('Runman5');
       7 : Execute('Runman6');
       8 : Execute('Runmanxx');
       9 : Execute('Runmanxd');
      10 : Execute('Birdjump');
      11 : Execute('Birddrop');
      12 : Execute('XRunman');
    end;
  until Quit;
end;

procedure Done;
begin
  RestoreScreen(DosScreen);
  CursorOn;
end;

begin
  Init;
  Run;
  Done;
end.

