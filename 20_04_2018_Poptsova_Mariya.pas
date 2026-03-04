PROGRAM Task1(INPUT, OUTPUT);
VAR
  X, Divisor: INT64;
  Prime: INTEGER;
BEGIN
  WRITE('Enter X = ');
  READLN(X);
  Divisor := 2;
  Prime := 1;
  WHILE Divisor <= sqrt(X)
  DO
    BEGIN
      IF X MOD Divisor = 0
      THEN
        PRIME := 0;
      Divisor := Divisor + 1;
    END;
  IF Prime = 0
  THEN
    WRITELN('This number is not prime')
  ELSE
    WRITELN('This number is prime');
    READLN
END.