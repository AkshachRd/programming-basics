PROGRAM Star(INPUT, OUTPUT);
USES
  CRT;
VAR
  X, Y: INTEGER;
BEGIN
  CLRSCR;
  CURSOROFF;
  X := 40;
  Y := 1;
  WHILE TRUE
  DO
    BEGIN
      GOTOXY(X, Y);
      WRITE('*');
      DELAY(100);
      GOTOXY(X, Y);
      WRITE(' ');
      Y := Y + 1;
      IF Y >= 26
      THEN
        Y := 1
    END
END.
