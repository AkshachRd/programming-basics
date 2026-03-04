PROGRAM Num(INPUT, OUTPUT);
VAR
  N, I: INTEGER;
  A: ARRAY[1 .. 3] OF INTEGER;
BEGIN
  ASSIGN(INPUT, 'input.txt');
  RESET(INPUT);
  ASSIGN(OUTPUT, 'output.txt');
  REWRITE(OUTPUT);
  READLN(N);
  I := N;
  A[1] := N DIV 100;
  A[2] := (N MOD 100) DIV 10;
  A[3] := N MOD 10;
  IF A[2] < A[3]
  THEN
    IF A[1] > A[2]
    THEN
      BEGIN
        N := A[2];
        A[2] := A[1];
        A[1] := N;
        IF A[2] > A[3]
        THEN
          BEGIN
            N := A[3];
            A[3] := A[2];
            A[2] := N;
            IF A[1] = 0
            THEN
              BEGIN
                N := A[2];
                A[2] := A[1];
                A[1] := N
              END
          END
        ELSE
          IF A[1] = 0
          THEN
            BEGIN
              N := A[2];
              A[2] := A[1];
              A[1] := N
            END
      END;
  IF A[2] >= A[3]
  THEN
    BEGIN
      N := A[3];
      A[3] := A[2];
      A[2] := N;
      IF A[1] > A[2]
      THEN
        BEGIN
          N := A[2];
          A[2] := A[1];
          A[1] := N;
          IF A[2] > A[3]
          THEN
            BEGIN
              N := A[3];
              A[3] := A[2];
              A[2] := N;
              IF A[1] = 0
              THEN
                BEGIN
                  N := A[2];
                  A[2] := A[1];
                  A[1] := N
                END
            END
          ELSE
            IF A[1] = 0
            THEN
              BEGIN
                N := A[2];
                A[2] := A[1];
                A[1] := N
              END
        END
    END;
  IF (A[1] = 0) AND (A[2] = 0)
  THEN
    WRITELN(I)
  ELSE
    WRITELN(A[1], A[2], A[3])
END.
