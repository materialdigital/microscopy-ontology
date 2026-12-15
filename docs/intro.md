# Background and Motivation

Microscopy and microanalysis are central to characterizing material structure and properties. Different instruments and workflows generate images, spectra, diffraction patterns, metadata and derived measurements in heterogeneous formats. Reproducible interpretation requires knowledge of the examined specimen, the microscopy process, instrument settings, calibration, acquisition conditions and subsequent evaluation steps.

The **Microscopy Ontology (MO)** provides a machine-readable vocabulary to describe this context and make data linkable across instruments, laboratories and research projects. It supports ontology-based mapping of instrument exports and laboratory information to RDF knowledge graphs.

## Scientific origin

MO was developed within the frame of the **Platform MaterialDigital** project, as a collaboration between **BAM** and **NIST**. Its original development drew on natural-language-processing (NLP) analysis of microscopy literature, including two decades of _Microscopy and Microanalysis_ conference proceedings. The methodology and initial scope are described in Bayerlein et al. (2024), DOI: 10.1007/s40192-024-00378-y.

An [earlier MO repository](https://github.com/materialdigital/application-ontologies/tree/main/microscopy_ontology_MO) remains available for historical reference.

## Ontological foundations

The present ontology uses the PMD Core Ontology **(PMDco)** and the associated logistics application ontology (module) **LOG** in appropriate versions, as configured in `mo-odk.yaml`. The BFO-based framework distinguishes material entities, processes, qualities, roles and information content entities. The intent is to reuse existing PMDco concepts, introduce MO-specific terms only where required, and connect classes with appropriate subclass axioms and established object properties. Particularly referring to the latter, it is a modeling decision to define as few — or ideally no — new object properties as possible, but to reuse existing ones, instead.

## Connection to microstructure

Microscopy results often provide evidence for grains, interfaces, phases, defects and other microstructural entities. The [PMDco microstructure module](https://github.com/materialdigital/core-ontology-microstructure-module) is a natural complementary resource for describing those physical features. Alignment should distinguish a microstructural entity from an image, measurement datum or interpretation about it. No direct import of that module is assumed yet.
