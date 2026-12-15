# Ontology Scope and Structure

MO focuses on microscopy-specific experimental processes and their data context.

## Main areas

1. **Microscopy methods:** optical, scanning electron, transmission electron, scanning transmission electron, scanning probe and ion microscopy; diffraction and microanalysis techniques.
2. **Instruments and components:** microscopes, electron sources, detectors, lenses, apertures, stages, chambers and related components.
3. **Acquisition and preparation:** specimen preparation, instrument configuration, exposure and dwell times, beam parameters, calibration and acquisition processes.
4. **Information artifacts:** images, diffraction patterns, spectra, files, acquisition metadata and derived results.
5. **Observations and evaluation:** measurements, reconstruction, analysis and interpretations of observed features.

## Modelling principles

- Reuse PMDco 3.0.0 and LOG 1.0.2 terms wherever semantically appropriate.
- Separate physical entities from information artifacts and the processes that generate them.
- Use persistent MO entity IRIs in the configured `https://w3id.org/pmd/mo/` namespace.
- Prefer bilingual English/German labels and Aristotelian definitions (genus plus differentia).
- Prefer subclass axioms and existing BFO/RO/OBI properties; avoid unnecessary custom relations or equivalent-class axioms.
- Validate every class assignment and imported IRI against the actual versioned import modules.
