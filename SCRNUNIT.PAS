unit ScrnUnit;

interface

uses Crt;

type
  TScreenRec = record
                 Data : array[1..4000] of byte;
                 OldX : byte;
                 OldY : byte;
                 Attr : byte;
               end;

var
  SavedScreen: TScreenRec;

procedure SaveScreen(var Rec: TScreenRec);
procedure RestoreScreen(var Rec: TScreenRec);

implementation

procedure SaveScreen(var Rec: TScreenRec);
begin
  Rec.OldX := WhereX;
  Rec.OldY := WhereY;
  Rec.Attr := TextAttr;
  Move(Mem[$B800:0000], Rec.Data, 4000);
end;

procedure RestoreScreen(var Rec: TScreenRec);
begin
  Move(Rec.Data, Mem[$B800:0000], 4000);
  GotoXY(Rec.OldX, Rec.OldY);
  TextAttr := Rec.Attr;
end;

end.
