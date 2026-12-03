\ Question 19/20: edge formulation of the unsplittable multicommodity flow problem, BalticLine.
\ x{k}_{ij} = 1 if commodity k uses edge (i,j). Commodities: 1: A->C (d=2), 2: E->C (d=1), 3: B->A (d=3).
\ Solve as LP (Q19): julia Models/solve_lp.jl Models/q19.lp --relax     as IP (Q20): without --relax

Minimize
 obj:
   10 x1_AB + 14 x1_AD + 2 x1_BC + 12 x1_BD + 2 x1_CD + 2 x1_DA + 18 x1_DB + 18 x1_DC + 2 x1_DE + 10 x1_EA +
   5 x2_AB + 7 x2_AD + 1 x2_BC + 6 x2_BD + 1 x2_CD + 1 x2_DA + 9 x2_DB + 9 x2_DC + 1 x2_DE + 5 x2_EA +
   15 x3_AB + 21 x3_AD + 3 x3_BC + 18 x3_BD + 3 x3_CD + 3 x3_DA + 27 x3_DB + 27 x3_DC + 3 x3_DE + 15 x3_EA

Subject To
\ (2)-(4) flow balance: inflow - outflow = -1 at the source, +1 at the target, 0 elsewhere
 bal1_A: x1_DA + x1_EA - x1_AB - x1_AD = -1
 bal1_B: x1_AB + x1_DB - x1_BC - x1_BD = 0
 bal1_C: x1_BC + x1_DC - x1_CD = 1
 bal1_D: x1_AD + x1_BD + x1_CD - x1_DA - x1_DB - x1_DC - x1_DE = 0
 bal1_E: x1_DE - x1_EA = 0
 bal2_A: x2_DA + x2_EA - x2_AB - x2_AD = 0
 bal2_B: x2_AB + x2_DB - x2_BC - x2_BD = 0
 bal2_C: x2_BC + x2_DC - x2_CD = 1
 bal2_D: x2_AD + x2_BD + x2_CD - x2_DA - x2_DB - x2_DC - x2_DE = 0
 bal2_E: x2_DE - x2_EA = -1
 bal3_A: x3_DA + x3_EA - x3_AB - x3_AD = 1
 bal3_B: x3_AB + x3_DB - x3_BC - x3_BD = -1
 bal3_C: x3_BC + x3_DC - x3_CD = 0
 bal3_D: x3_AD + x3_BD + x3_CD - x3_DA - x3_DB - x3_DC - x3_DE = 0
 bal3_E: x3_DE - x3_EA = 0
\ (5) capacity: all containers on the edge fit
 cap_AB: 2 x1_AB + 1 x2_AB + 3 x3_AB <= 3
 cap_AD: 2 x1_AD + 1 x2_AD + 3 x3_AD <= 6
 cap_BC: 2 x1_BC + 1 x2_BC + 3 x3_BC <= 4
 cap_BD: 2 x1_BD + 1 x2_BD + 3 x3_BD <= 3
 cap_CD: 2 x1_CD + 1 x2_CD + 3 x3_CD <= 6
 cap_DA: 2 x1_DA + 1 x2_DA + 3 x3_DA <= 1
 cap_DB: 2 x1_DB + 1 x2_DB + 3 x3_DB <= 4
 cap_DC: 2 x1_DC + 1 x2_DC + 3 x3_DC <= 5
 cap_DE: 2 x1_DE + 1 x2_DE + 3 x3_DE <= 3
 cap_EA: 2 x1_EA + 1 x2_EA + 3 x3_EA <= 5
\ (6) lower bound (only the edges with l > 0; for the others the constraint always holds)
 low_BC: 2 x1_BC + 1 x2_BC + 3 x3_BC >= 1
 low_DC: 2 x1_DC + 1 x2_DC + 3 x3_DC >= 2

Binary
  x1_AB x1_AD x1_BC x1_BD x1_CD x1_DA x1_DB x1_DC x1_DE x1_EA
  x2_AB x2_AD x2_BC x2_BD x2_CD x2_DA x2_DB x2_DC x2_DE x2_EA
  x3_AB x3_AD x3_BC x3_BD x3_CD x3_DA x3_DB x3_DC x3_DE x3_EA

End
