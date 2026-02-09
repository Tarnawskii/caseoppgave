DECLARE @DailyReturns TABLE (
  DayNumber INT,
  DailyReturn DECIMAL(18, 9)
);
DECLARE @TWR DECIMAL(18, 9);

INSERT INTO @DailyReturns
  (DayNumber, DailyReturn)
VALUES
  (1, 0),
  (2, 0),
  (3, -0.006253657),
  (4, -0.00361612),
  (5, -0.004777986),
  (6, -0.026842209),
  (7, 0.000095331),
  (8, 0),
  (9, 0),
  (10, -0.004793408);

SELECT @TWR = EXP(SUM(LOG(1 + DailyReturn))) - 1
FROM @DailyReturns;

SELECT @TWR AS TWR;