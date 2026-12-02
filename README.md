# 42115 Network Optimization – Project Assignment Part 2 (practice)

Own practice version of Questions 17–32, without solutions. Each question has the task text,
a "Study material" box with where to look in the course material, and an empty answer.

- `main.tex` – compile this (Overleaf: New Project → Import from GitHub, or upload the ZIP).
- `Sections/05_…`, `Sections/06_…` – the questions.
- `Models/solve_lp.jl` – solves a CPLEX LP file with HiGHS and prints values, duals and reduced costs:
  `julia +release Models/solve_lp.jl Models/model.lp [--relax]`
