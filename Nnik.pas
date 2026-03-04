PROGRAM Nnik(INPUT, OUTPUT);
VAR
  N, S, S1, S2, X, Y: LONGINT;
BEGIN
  ASSIGN(INPUT, 'input.txt');
  RESET(INPUT);
  ASSIGN(OUTPUT, 'output.txt');
  REWRITE(OUTPUT);
  READLN(N, S);
  S1 := (N * (N + 1)) DIV 2;
  S2 := S1 - S;
  IF S2 > N + (N - 1)
  THEN
    WRITELN('NO')
  ELSE
    BEGIN
      IF (S2 MOD 2) = 0
      THEN
        BEGIN
          WRITELN('YES');
          X := S2 DIV 2 - 1;
          Y := S2 DIV 2 + 1;
        END
      ELSE
        BEGIN
          WRITELN('YES');
          X := S2 DIV 2;
          Y := S2 DIV 2 + 1;
        END;
      WRITELN(X, ' ', Y)
    END
END.