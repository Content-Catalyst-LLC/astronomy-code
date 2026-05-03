"""
Transit Photometry: Planet Radius from Transit Depth

Educational example showing the relationship between transit depth and
planet-to-star radius ratio.
"""

from math import sqrt


def planet_radius_from_transit_depth(star_radius_m: float, transit_depth_fraction: float) -> float:
    """
    Estimate planet radius from transit depth.

    transit_depth_fraction is approximately (planet_radius / star_radius)^2.
    """
    return star_radius_m * sqrt(transit_depth_fraction)


if __name__ == "__main__":
    solar_radius_m = 6.957e8
    example_depth = 0.01

    planet_radius_m = planet_radius_from_transit_depth(solar_radius_m, example_depth)
    print(f"Estimated planet radius: {planet_radius_m:.3e} m")
