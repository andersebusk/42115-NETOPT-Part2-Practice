\ Restricted master problem (13) of BalticLine with route 9 (BCDEA) added, LP.
\ x{r} = route r of the Question 22 table: x4 ADC, x5 EABC, x10 BDEA, x9 BCDEA.
\ Rows are named by their duals: y_ij (9), yl_ij (10), y{k} (11).

Minimize
 obj: 32 x4 + 11 x5 + 36 x10 + 24 x9

Subject To
\ (9) 
 y_AB: x5 <= 3
 y_AD: 2 x4 <= 6
 y_BC: x5 + 3 x9 <= 4
 y_BD: 3 x10 <= 3
 y_CD: 3 x9 <= 6
 y_DC: 2 x4 <= 5
 y_DE: 3 x9 + 3 x10 <= 3
 y_EA: x5 + 3 x9 + 3 x10 <= 5
\ (10) lower bound, only for the edges with l_ij > 0
 yl_BC: x5 + 3 x9 >= 1
 yl_DC: 2 x4 >= 2
\ (11) each commodity uses exactly one route
 y1: x4 = 1
 y2: x5 = 1
 y3: x9 + x10 = 1


End
