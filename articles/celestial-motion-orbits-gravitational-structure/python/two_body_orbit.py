"""
Two-Body Orbital Motion

Educational simulation of a small body orbiting a central mass.
This simplified model uses Newtonian gravity and a basic time-stepping method.
It is designed for conceptual astronomy articles, not mission design.
"""

from dataclasses import dataclass
from math import sqrt
from typing import List, Tuple


G = 6.67430e-11  # gravitational constant, m^3 kg^-1 s^-2


@dataclass
class State:
    x_m: float
    y_m: float
    vx_m_s: float
    vy_m_s: float


def acceleration(x_m: float, y_m: float, central_mass_kg: float) -> Tuple[float, float]:
    """Return gravitational acceleration toward the central mass."""
    radius_m = sqrt(x_m**2 + y_m**2)
    factor = -G * central_mass_kg / radius_m**3
    return factor * x_m, factor * y_m


def simulate_orbit(initial_state: State, central_mass_kg: float, dt_s: float, steps: int) -> List[State]:
    """Simulate orbital motion using a simple semi-implicit Euler method."""
    state = initial_state
    history = [state]

    for _ in range(steps):
        ax_m_s2, ay_m_s2 = acceleration(state.x_m, state.y_m, central_mass_kg)

        vx_new = state.vx_m_s + ax_m_s2 * dt_s
        vy_new = state.vy_m_s + ay_m_s2 * dt_s

        x_new = state.x_m + vx_new * dt_s
        y_new = state.y_m + vy_new * dt_s

        state = State(x_new, y_new, vx_new, vy_new)
        history.append(state)

    return history


if __name__ == "__main__":
    solar_mass_kg = 1.98847e30
    astronomical_unit_m = 1.495978707e11

    earth_like_initial_state = State(
        x_m=astronomical_unit_m,
        y_m=0.0,
        vx_m_s=0.0,
        vy_m_s=29_780.0
    )

    orbit = simulate_orbit(
        initial_state=earth_like_initial_state,
        central_mass_kg=solar_mass_kg,
        dt_s=24 * 3600,
        steps=365
    )

    final_state = orbit[-1]
    print(final_state)
