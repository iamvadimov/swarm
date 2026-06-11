using LinearAlgebra

mutable struct GreyWolf
    position::Vector{Float64}
    fitness::Float64
end

function target_fitness(pos::Vector{Float64}, target::Vector{Float64})
    return norm(pos - target)
end

function run_gwo(
    num_bpla::Int,
    dim::Int,
    max_iter::Int,
    target::Vector{Float64},
    lb::Float64,
    ub::Float64,
)
    swarm = [
        GreyWolf(lb .+ (ub - lb) .* rand(dim), 0.0)
        for _ in 1:num_bpla
    ]

    alpha_pos, beta_pos, delta_pos = zeros(dim), zeros(dim), zeros(dim)
    alpha_fit, beta_fit, delta_fit = Inf, Inf, Inf

    for t in 1:max_iter
        # Evaluate fitness and update leader hierarchy.
        for i in 1:num_bpla
            swarm[i].fitness = target_fitness(swarm[i].position, target)

            if swarm[i].fitness < alpha_fit
                delta_fit, delta_pos = beta_fit, copy(beta_pos)
                beta_fit, beta_pos = alpha_fit, copy(alpha_pos)
                alpha_fit, alpha_pos = swarm[i].fitness, copy(swarm[i].position)
            elseif swarm[i].fitness < beta_fit
                delta_fit, delta_pos = beta_fit, copy(beta_pos)
                beta_fit, beta_pos = swarm[i].fitness, copy(swarm[i].position)
            elseif swarm[i].fitness < delta_fit
                delta_fit, delta_pos = swarm[i].fitness, copy(swarm[i].position)
            end
        end

        # Linearly decreasing exploration coefficient.
        a = 2.0 - t * (2.0 / max_iter)

        # Update positions using alpha, beta, and delta leaders.
        for i in 1:num_bpla
            X = swarm[i].position

            A1 = 2 .* a .* rand(dim) .- a
            C1 = 2 .* rand(dim)
            D_alpha = abs.(C1 .* alpha_pos .- X)
            X1 = alpha_pos .- A1 .* D_alpha

            A2 = 2 .* a .* rand(dim) .- a
            C2 = 2 .* rand(dim)
            D_beta = abs.(C2 .* beta_pos .- X)
            X2 = beta_pos .- A2 .* D_beta

            A3 = 2 .* a .* rand(dim) .- a
            C3 = 2 .* rand(dim)
            D_delta = abs.(C3 .* delta_pos .- X)
            X3 = delta_pos .- A3 .* D_delta

            swarm[i].position = clamp.((X1 + X2 + X3) ./ 3.0, lb, ub)
        end

        if t % 10 == 0
            println("GWO iteration $t: best distance = $alpha_fit")
        end
    end

    return alpha_pos, alpha_fit
end
