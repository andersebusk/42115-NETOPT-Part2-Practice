\ Restricted master problem of BalticLine, column generation iteration 1 (LP).
\ x{r} = route r of the Question 22 table:
\ x4 ADC, x5 EABC, x10 BDEA, x9 BCDEA, x1 ABC.
\ Added in this iteration: x1 (ABC).
\ Rows are named by their duals: y_ij (9), yl_ij (10), y{k} (11).

Minimize
 obj: 32 x4 + 11 x5 + 36 x10 + 24 x9 + 12 x1

Subject To
\ (9) capacity
 y_AB: x5 + 2 x1 <= 3
 y_AD: 2 x4 <= 6
 y_BC: x5 + 3 x9 + 2 x1 <= 4
 y_BD: 3 x10 <= 3
 y_CD: 3 x9 <= 6
 y_DC: 2 x4 <= 5
 y_DE: 3 x10 + 3 x9 <= 3
 y_EA: x5 + 3 x10 + 3 x9 <= 5
\ (10) lower bounds
 yl_BC: x5 + 3 x9 + 2 x1 >= 1
 yl_DC: 2 x4 >= 2
\ (11) each commodity uses exactly one route
 y1: x4 + x1 = 1
 y2: x5 = 1
 y3: x10 + x9 = 1

End
