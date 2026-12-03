\ LP-relaxation of the path formulation (8)-(11) of BalticLine.
\ Constraint (12) is omitted: the only bounds are x_r >= 0 (default).
\ x{r} = 1 if route r of the Question 22 table is used
\ (r = 1..4: commodity 1, 5..8: commodity 2, 9..10: commodity 3).
\ Rows are named by their duals: y_ij (9), yl_ij (10), y{k} (11).

Minimize
 obj: 12 x1 + 40 x2 + 34 x3 + 32 x4 + 11 x5
    + 25 x6 + 22 x7 + 21 x8 + 24 x9 + 36 x10

Subject To
\ (9) capacity: sum of d_k x_r over routes using (i,j) <= u_ij
\     (no route uses DA)
 y_AB: 2 x1 + 2 x2 + x5 + x6 <= 3
 y_AD: 2 x3 + 2 x4 + x7 + x8 <= 6
 y_BC: 2 x1 + 2 x3 + x5 + x7 + 3 x9 <= 4
 y_BD: 2 x2 + x6 + 3 x10 <= 3
 y_CD: 3 x9 <= 6
 y_DB: 2 x3 + x7 <= 4
 y_DC: 2 x2 + 2 x4 + x6 + x8 <= 5
 y_DE: 3 x9 + 3 x10 <= 3
 y_EA: x5 + x6 + x7 + x8 + 3 x9 + 3 x10 <= 5
\ (10) lower bound, only for the edges with l_ij > 0
 yl_BC: 2 x1 + 2 x3 + x5 + x7 + 3 x9 >= 1
 yl_DC: 2 x2 + 2 x4 + x6 + x8 >= 2
\ (11) each commodity uses exactly one route
 y1: x1 + x2 + x3 + x4 = 1
 y2: x5 + x6 + x7 + x8 = 1
 y3: x9 + x10 = 1

End
