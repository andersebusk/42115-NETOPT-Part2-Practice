# Solve an LP or IP written in CPLEX LP format and print the solution.
#
# Usage (from the repository folder):
#   julia +release Models/solve_lp.jl Models/model.lp           solve as written (Binary/General respected)
#   julia +release Models/solve_lp.jl Models/model.lp --relax   solve the LP-relaxation
#
# For an LP the script also prints the dual value of every named constraint and
# the reduced cost of every variable. Sign convention (minimisation):
#   <= constraint: dual <= 0,   >= constraint: dual >= 0,   = constraint: free.
# Tip (assignment p. 15): write variable upper bounds as constraints, not in a
# Bounds section, if you need their dual values.

using JuMP, HiGHS, Printf

if isempty(ARGS)
    println("Usage: julia +release solve_lp.jl <model.lp> [--relax]")
    exit(1)
end
path = ARGS[1]
relax = "--relax" in ARGS

model = read_from_file(path)
set_optimizer(model, HiGHS.Optimizer)
set_silent(model)
relax && relax_integrality(model)
optimize!(model)

println("Model:  ", path, relax ? "  (LP-relaxation)" : "")
println("Status: ", termination_status(model))
if !has_values(model)
    exit(0)
end
@printf("Objective: %.6g\n\n", objective_value(model))

println("Variables (non-zero):")
for x in sort(all_variables(model), by = name)
    v = value(x)
    abs(v) > 1e-9 && @printf("  %-12s = %.6g\n", name(x), v)
end

if has_duals(model)
    println("\nConstraints (dual values):")
    for (F, S) in list_of_constraint_types(model)
        F == VariableRef && continue
        for c in all_constraints(model, F, S)
            @printf("  %-12s dual = %.6g\n", name(c), dual(c))
        end
    end
    println("\nReduced costs:")
    for x in sort(all_variables(model), by = name)
        @printf("  %-12s = %.6g\n", name(x), reduced_cost(x))
    end
elseif !relax
    println("\n(No duals for an integer model. Use --relax to see the LP duals.)")
end
