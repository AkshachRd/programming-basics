PROGRAM Vasya(INPUT, OUTPUT);
VAR
  N, A, A1, I: BYTE;
BEGIN
  ASSIGN(INPUT, 'input.txt');
  RESET(INPUT);
  ASSIGN(OUTPUT, 'output.txt');
  REWRITE(OUTPUT);
  READLN(N);
  A1 := 0;
  FOR  I := 1 TO N
  DO
    BEGIN
      READLN(A);
      IF A1 = 0
      THEN
        A1 := A;
      IF A < A1
      THEN
        A1 := A
    END;
    WRITELN(A1)
END.
