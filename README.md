# Astronomy Code

Open computational repository for the Astronomy knowledge series.

This repository supports article-level astronomy workflows across celestial mechanics, astronomical imaging, photometry, spectroscopy, exoplanet light curves, survey catalogs, orbital simulation, n-body modeling, cosmological data interpretation, metadata design, and reproducible astronomical research.

## Repository Structure

- `articles/` — article-level folders with code, data, notebooks, documentation, and outputs
- `shared/schemas/` — SQL schemas and reusable data structures
- `shared/governance/` — provenance, data-quality, and reproducibility notes
- `shared/tests/` — lightweight tests for reusable scripts
- `shared/workflows/` — reusable workflow notes and templates
- `shared/tools/` — optional Rust, Go, and C utilities for validation, services, or instrument-adjacent examples

## Language Strategy

Core:
- Python for astronomical data analysis, imaging, simulation, automation, and scientific computing
- R for time-series statistics, survey summaries, uncertainty, and reproducible reporting
- SQL for catalogs, observation metadata, instrument logs, and provenance
- Notebooks for transparent, executable explanation

Selective advanced use:
- Julia for orbital dynamics, differential equations, and high-performance simulation
- C++ and Fortran for performance-aware numerical examples and legacy/HPC-style modeling patterns
- Rust for safe command-line validation tools
- Go for lightweight catalog/data services
- C for instrument-adjacent or low-level examples when useful

## License

MIT License.
