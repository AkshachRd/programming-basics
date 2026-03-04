PROGRAM Working(INPUT, OUTPUT);
VAR
  X, D: INT64;
  Prime, K, N: INTEGER;
BEGIN
  WRITELN('Enter X');
  READLN(X);
  WRITELN('Enter K');
  READLN(K);
  WRITELN('Enter N');
  READLN(N);
  D := 2;
  Prime := 1;
  WHILE N <= K
  DO
    BEGIN
      WHILE D < N
      DO
        BEGIN
          IF (N MOD D) <= SQRT(N)
          THEN
            Prime := 0;
            D := D + 1;
          END;
    IF Prime = 1
    THEN
      WRITELN(N);
      N := N + 1;
    END;
  READLN();
END.
