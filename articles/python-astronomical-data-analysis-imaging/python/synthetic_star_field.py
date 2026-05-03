"""
Synthetic Astronomical Image Analysis

This educational workflow creates a tiny synthetic star field, estimates a
background level, detects bright sources, and exports a simple source catalog.
Real astronomy workflows should use calibrated data, documented instruments,
uncertainty models, and appropriate packages such as astropy where available.
"""

import csv
from statistics import median
from typing import List, Dict


Image = List[List[float]]


def estimate_background(image: Image) -> float:
    """Estimate image background using the median pixel value."""
    pixels = [value for row in image for value in row]
    return median(pixels)


def detect_sources(image: Image, threshold_above_background: float) -> List[Dict[str, float]]:
    """Detect simple bright pixels as source candidates."""
    background = estimate_background(image)
    threshold = background + threshold_above_background
    sources = []

    for y_index, row in enumerate(image):
        for x_index, value in enumerate(row):
            if value > threshold:
                sources.append({
                    "x_pixel": x_index,
                    "y_pixel": y_index,
                    "brightness": value,
                    "background": background,
                    "signal_above_background": value - background
                })

    return sources


def write_catalog(sources: List[Dict[str, float]], output_path: str) -> None:
    """Write detected sources to a CSV catalog."""
    if not sources:
        return

    with open(output_path, "w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(file, fieldnames=list(sources[0].keys()))
        writer.writeheader()
        writer.writerows(sources)


if __name__ == "__main__":
    synthetic_image = [
        [10, 11, 10, 12, 11],
        [10, 80, 11, 12, 10],
        [11, 10, 12, 95, 11],
        [10, 11, 10, 12, 10],
        [12, 10, 70, 11, 10],
    ]

    detected_sources = detect_sources(synthetic_image, threshold_above_background=40)
    write_catalog(
        detected_sources,
        "articles/python-astronomical-data-analysis-imaging/outputs/synthetic_source_catalog.csv"
    )

    for source in detected_sources:
        print(source)
