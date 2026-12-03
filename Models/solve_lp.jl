# Solve an LP or IP written in CPLEX LP format and print the solution.
#
# Usage (from the repository folder):
#   julia Models/solve_lp.jl Models/model.lp           solve as written (Binary/General respected)
#   julia Models/solve_lp.jl Models/model.lp --relax   solve the LP-relaxation
#
# For an LP the script also prints the dual value of every named constraint and
# the reduced cost of every variable. Sign convention (minimisation):
#   <= constraint: dual <= 0,   >= constraint: dual >= 0,   = constraint: free.
# Tip (assignment p. 15): write variable upper bounds as constraints, not in a
# Bounds section, if you need their dual values.

using JuMP, HiGHS, Printf

# Press the play button in VS Code: with no arguments the script solves the file
# `model.lp` in this folder. Edit these two lines to change that.
const DEFAULT_MODEL = "model.lp"      # file name, relative to this script's folder
const DEFAULT_RELAX = false           # true = solve the LP-relaxation

path = isempty(ARGS) ? joinpath(@__DIR__, DEFAULT_MODEL) : ARGS[1]
if !isfile(path) && isfile(joinpath(@__DIR__, path))
    path = joinpath(@__DIR__, path)
end
relax = DEFAULT_RELAX || "--relax" in ARGS
if !isfile(path)
    println("Model file not found: ", path)
    println("Put your model in ", @__DIR__, " as ", DEFAULT_MODEL, ", or run: julia solve_lp.jl <model.lp> [--relax]")
    exit(1)
end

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
