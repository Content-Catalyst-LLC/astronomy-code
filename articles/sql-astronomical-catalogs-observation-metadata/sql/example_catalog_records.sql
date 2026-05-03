-- Example astronomical catalog records for educational workflows.

INSERT INTO astronomical_object (
    object_id,
    object_name,
    object_type,
    right_ascension_deg,
    declination_deg,
    reference_frame,
    discovery_source,
    notes
) VALUES
('SYNTH_STAR_001', 'Synthetic Star 001', 'star', 210.1234, -12.4567, 'ICRS', 'synthetic_example', 'Synthetic source for astronomy workflow examples'),
('SYNTH_EXO_001', 'Synthetic Exoplanet Candidate 001', 'exoplanet_candidate', 88.1234, 22.4567, 'ICRS', 'synthetic_example', 'Synthetic transit-like object');

INSERT INTO observation_session (
    session_id,
    observatory_name,
    instrument_name,
    observer_or_pipeline,
    observation_start_utc,
    observation_end_utc,
    wavelength_band,
    data_product_path,
    quality_flag
) VALUES
('SYNTH_SESSION_001', 'Synthetic Observatory', 'Synthetic CCD', 'educational_pipeline', '2026-04-01T00:00:00Z', '2026-04-01T04:00:00Z', 'visible', 'data/synthetic_light_curve.csv', 'synthetic');

INSERT INTO photometry_measurement (
    object_id,
    session_id,
    observed_at_utc,
    filter_band,
    magnitude,
    magnitude_uncertainty,
    processing_notes
) VALUES
('SYNTH_STAR_001', 'SYNTH_SESSION_001', '2026-04-01T00:00:00Z', 'V', 12.41, 0.02, 'Synthetic educational measurement'),
('SYNTH_EXO_001', 'SYNTH_SESSION_001', '2026-04-01T00:10:00Z', 'V', 13.05, 0.03, 'Synthetic transit-like measurement');
