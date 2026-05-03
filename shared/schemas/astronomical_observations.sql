-- Astronomy observation metadata schema.
-- Designed for object catalogs, observation logs, photometry records, and reproducible workflows.

CREATE TABLE IF NOT EXISTS astronomical_object (
    object_id TEXT PRIMARY KEY,
    object_name TEXT,
    object_type TEXT,
    right_ascension_deg REAL,
    declination_deg REAL,
    reference_frame TEXT DEFAULT 'ICRS',
    discovery_source TEXT,
    notes TEXT
);

CREATE TABLE IF NOT EXISTS observation_session (
    session_id TEXT PRIMARY KEY,
    observatory_name TEXT,
    instrument_name TEXT,
    observer_or_pipeline TEXT,
    observation_start_utc TEXT NOT NULL,
    observation_end_utc TEXT,
    wavelength_band TEXT,
    data_product_path TEXT,
    quality_flag TEXT DEFAULT 'unchecked'
);

CREATE TABLE IF NOT EXISTS photometry_measurement (
    measurement_id INTEGER PRIMARY KEY AUTOINCREMENT,
    object_id TEXT NOT NULL,
    session_id TEXT NOT NULL,
    observed_at_utc TEXT NOT NULL,
    filter_band TEXT NOT NULL,
    magnitude REAL NOT NULL,
    magnitude_uncertainty REAL,
    flux REAL,
    flux_unit TEXT,
    processing_notes TEXT,
    created_at_utc TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (object_id) REFERENCES astronomical_object(object_id),
    FOREIGN KEY (session_id) REFERENCES observation_session(session_id)
);

CREATE TABLE IF NOT EXISTS processing_record (
    processing_id INTEGER PRIMARY KEY AUTOINCREMENT,
    session_id TEXT,
    workflow_name TEXT NOT NULL,
    workflow_version TEXT,
    script_path TEXT,
    processing_notes TEXT,
    processed_at_utc TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES observation_session(session_id)
);
