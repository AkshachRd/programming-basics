PROGRAM IOAarray(INPUT, OUTPUT);
VAR
  N: INTEGER;
  A: ARRAY[1..100] OF REAL;
PROCEDURE InputArray;
VAR
  I: INTEGER;
BEGIN
  WRITELN('Enter N');
  READLN(N);
  FOR I := 1 TO N
  DO
    READLN(A[I])
END;
PROCEDURE OutputArray;
VAR
  I: INTEGER;
BEGIN
  WRITELN('Ваш массив: ');
  FOR I := 1 TO N
  DO
    WRITE(A[I]:0:1, ' ')
END;
BEGIN
  InputArray;
  OutputArray;
  READLN()
END.
