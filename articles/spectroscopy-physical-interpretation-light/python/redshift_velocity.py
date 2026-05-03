"""
Redshift and Recessional Velocity

Educational low-redshift example using v ≈ zc.
For high redshift or precision cosmology, relativistic and cosmological
distance models are required.
"""

SPEED_OF_LIGHT_KM_S = 299_792.458


def approximate_recessional_velocity_km_s(redshift: float) -> float:
    """Approximate recessional velocity for small redshift values."""
    return redshift * SPEED_OF_LIGHT_KM_S


if __name__ == "__main__":
    example_redshift = 0.023
    velocity = approximate_recessional_velocity_km_s(example_redshift)
    print(f"Approximate recessional velocity: {velocity:.2f} km/s")
