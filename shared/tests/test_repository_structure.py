from pathlib import Path


def test_core_readme_exists():
    assert Path("README.md").exists()


def test_astronomy_schema_exists():
    assert Path("shared/schemas/astronomical_observations.sql").exists()


def test_python_orbit_example_exists():
    assert Path("articles/celestial-motion-orbits-gravitational-structure/python/two_body_orbit.py").exists()
