PROGRAM PArray(INPUT, OUTPUT);
VAR
  Min, Max, N: INTEGER;
  A: ARRAY[1 .. 100] OF INTEGER;
PROCEDURE Reading;
VAR
  I: INTEGER;
BEGIN
  WRITELN('Enter numbers of elements');
  READLN(N);
  WRITELN('Enter the array');
  FOR I := 1 TO N
  DO
    READLN(A[I])
END;
PROCEDURE Finding;
VAR
  I: INTEGER;
BEGIN
  Min := A[1];
  Max := A[1];
  FOR I := 2 TO N
  DO
    BEGIN
      IF Min > A[I]
      THEN
        Min := A[I];
      IF Max < A[I]
      THEN
        Max := A[I]
    END
END;
PROCEDURE Output;
BEGIN
  WRITELN('Minimal = ', Min, ', Maximum = ', Max);
  READLN()
END;
BEGIN
  Reading;
  Finding;
  Output
END.

