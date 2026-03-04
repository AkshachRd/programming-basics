PROGRAM Progress(INPUT, OUTPUT);
VAR
  L: INTEGER;
  N, J: INT64;
BEGIN
  ASSIGN(INPUT, 'input.txt');
  RESET(INPUT);
  ASSIGN(OUTPUT, 'output.txt');
  REWRITE(OUTPUT);
  READLN(N);
  L := 0;
  J := 0;
  WHILE N <> 0
  DO
    BEGIN
      L := N MOD 10;
      J := L + J;
      N := N DIV 10;
    END;
  WRITELN(J);
END.