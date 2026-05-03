# Simple Orbital Integrator
#
# Educational Julia example for orbital dynamics.
# This is a simplified numerical demonstration, not a mission-grade integrator.

const G = 6.67430e-11

function acceleration(x, y, central_mass)
    r = sqrt(x^2 + y^2)
    factor = -G * central_mass / r^3
    return factor * x, factor * y
end

function simulate_orbit(x, y, vx, vy, central_mass, dt, steps)
    history = Vector{Tuple{Float64, Float64}}()

    for _ in 1:steps
        ax, ay = acceleration(x, y, central_mass)
        vx += ax * dt
        vy += ay * dt
        x += vx * dt
        y += vy * dt
        push!(history, (x, y))
    end

    return history
end

solar_mass = 1.98847e30
au = 1.495978707e11

orbit = simulate_orbit(au, 0.0, 0.0, 29_780.0, solar_mass, 24 * 3600.0, 365)
println(last(orbit))
