using LinearAlgebra

mutable struct SlimeMould
    position::Vector{Float64}
    fitness::Float64
end

function target_fitness(pos::Vector{Float64}, target::Vector{Float64})
    return norm(pos - target)
end

function run_sma(
    num_bpla::Int,
    dim::Int,
    max_iter::Int,
    target::Vector{Float64},
    lb::Float64,
    ub::Float64,
)
    swarm = [
        SlimeMould(lb .+ (ub - lb) .* rand(dim), 0.0)
        for _ in 1:num_bpla
    ]

    best_pos, best_fit = zeros(dim), Inf

    for t in 1:max_iter
        # Evaluate all agents.
        for i in 1:num_bpla
            swarm[i].fitness = target_fitness(swarm[i].position, target)
        end

        # Sort by fitness and update the global best.
        sort!(swarm, by = x -> x.fitness)

        if swarm[1].fitness < best_fit
            best_fit = swarm[1].fitness
            best_pos = copy(swarm[1].position)
        end

        bF, wF = swarm[1].fitness, swarm[end].fitness
        W = zeros(num_bpla, dim)

        # Compute adaptive venation weights.
        for i in 1:num_bpla
            r = rand(dim)
            ratio = (bF - swarm[i].fitness) / (bF - wF + 1e-10) + 1.0

            if i <= num_bpla / 2
                W[i, :] = 1.0 .+ r .* log.(ratio)
            else
                W[i, :] = 1.0 .- r .* log.(ratio)
            end
        end

        a = 0.5 * log((2.0 - t / max_iter) / (t / max_iter + 1e-10))
        vc = 1.0 - t / max_iter

        # Update positions.
        for i in 1:num_bpla
            if rand() < 0.03
                swarm[i].position = lb .+ (ub - lb) .* rand(dim)
            else
                p = tanh(abs(swarm[i].fitness - best_fit))
                vb = rand(dim) .* (2 * a) .- a

                if rand() < p
                    id_A = rand(1:num_bpla)
                    id_B = rand(1:num_bpla)

                    swarm[i].position = clamp.(
                        best_pos + vb .* (
                            W[i, :] .* swarm[id_A].position -
                            swarm[id_B].position
                        ),
                        lb,
                        ub,
                    )
                else
                    swarm[i].position = clamp.(vc .* swarm[i].position, lb, ub)
                end
            end
        end

        if t % 10 == 0
            println("SMA iteration $t: best distance = $best_fit")
        end
    end

    return best_pos, best_fit
end
