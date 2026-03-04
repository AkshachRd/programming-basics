PROGRAM DomashnyayaRabota(INPUT, OUTPUT);
VAR
  X, N, D: INTEGER;
BEGIN
  WRITELN('Enter N');
  READLN(N);
  WRITELN('Enter D');
  READLN(D);
  X := 2;
  WHILE (X <= N) or (X <= D)
  DO
    BEGIN
      WHILE ((N DIV X) <> 0) and ((D DIV X) <> 0)
      DO
        BEGIN
          N := N DIV X;
          D := D DIV X;
          X := X + 1
        END;
    END;
  WRITELN(N, '/', D);
  READLN()
END.