PROGRAM Massiv(INPUT, OUTPUT);
USES
  CRT;
TYPE
  TSnowflake = RECORD
                 X, Y: INTEGER;
                 T: INTEGER;
                 Colour: INTEGER;
               END;
VAR
  Snowflakes: ARRAY[1 .. 20] OF TSnowflake;
PROCEDURE GenerateNewSnowflake(VAR Snowflake: TSnowflake; GenY : BOOLEAN);
BEGIN
  Snowflake.X := RANDOM(80) + 1;
  IF GenY = TRUE
  THEN
    Snowflake.Y := RANDOM(20) + 1
  ELSE
    Snowflake.Y := 1;
  Snowflake.T := RANDOM(3) + 1;
  IF Snowflake.T = 1
  THEN
    Snowflake.Colour := 3;
  IF Snowflake.T = 2
  THEN
    Snowflake.Colour := 11;
  IF Snowflake.T = 3
  THEN
    Snowflake.Colour := 15;
END;
PROCEDURE InitSnow;
VAR
  I: INTEGER;
BEGIN
  FOR I := 1 TO 20
  DO
    GenerateNewSnowflake(Snowflakes[I], TRUE)
END;
PROCEDURE DrawSnow;
VAR
  I: INTEGER;
BEGIN
  FOR I := 1 TO 20
  DO
    BEGIN
      GOTOXY(Snowflakes[I].X, Snowflakes[I].Y);
      TEXTCOLOR(Snowflakes[I].Colour);
      WRITE('*')
    END
END;
PROCEDURE ClearSnow;
VAR
  I: INTEGER;
BEGIN
  FOR I := 1 TO 20
  DO
    BEGIN
      GOTOXY(Snowflakes[I].X, Snowflakes[I].Y);
      WRITE(' ')
    END
END;
PROCEDURE MoveSnow;
VAR
  I: INTEGER;
BEGIN
  FOR I := 1 TO 20
  DO
    BEGIN
      Snowflakes[I].Y := Snowflakes[I].Y + Snowflakes[I].T;
      IF Snowflakes[I].Y >= 26
      THEN
        GenerateNewSnowflake(Snowflakes[I], FALSE)
    END
END;
BEGIN
  RANDOMIZE;
  CURSOROFF;
  InitSnow;
  WHILE TRUE
  DO
    BEGIN
      DrawSnow;
      DELAY(100);
      ClearSnow;
      MoveSnow
    END
END.
