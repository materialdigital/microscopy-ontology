# Microscopy Ontology (MO)

The **Microscopy Ontology (MO)** is an application ontology for the semantic representation of microscopy and microanalysis in materials science and engineering. Developed within **Platform MaterialDigital** in collaboration with **NIST**, it describes microscopy techniques, instruments, specimen preparation, acquisition conditions, image and analytical data, and evaluation workflows.

MO supports the integration of heterogeneous instrument exports and laboratory metadata into interoperable, machine-readable knowledge graphs. It enables explicit links between microscopy experiments, equipment, materials, observations, and results and thereby supports FAIR data management, traceability and reuse.

## Ontological foundations

The current ODK configuration targets **PMD Core Ontology (PMDco) 3.0.0** and **LOG 1.0.2**. The ontology uses BFO-aligned distinctions between processes, material entities, qualities, roles, and information artifacts. Reuse of existing PMDco concepts is preferred over creating duplicate MO classes.

- Repository: [https://github.com/materialdigital/microscopy-ontology](https://github.com/materialdigital/microscopy-ontology)
- MO namespace: `https://w3id.org/pmd/mo/`
- Editable source: `src/ontology/mo-edit.owl`
- Ontology configuration: `src/ontology/mo-odk.yaml`
- Release variants: base, full and simple (OWL and Turtle)

## Scope and applications

MO provides terminology for optical, electron and ion microscopy, including SEM, TEM, STEM, diffraction, spectroscopy and related acquisition and evaluation parameters. It can support mapping of instrument metadata, image and spectrum files, processing steps and measurements to reusable semantic entities.

A promising complementary resource is the [PMDco microstructure module](https://github.com/materialdigital/core-ontology-microstructure-module), which can link microscopy observations to material microstructure concepts. **This is a proposed alignment, not an active dependency in the supplied ODK configuration.**

## Documentation

- [Overview](docs/index.md)
- [Background](docs/intro.md)
- [Ontology scope](docs/ontology-structure.md)
- [Use cases](docs/use-cases.md)
- [Citation](docs/cite.md)
- [Publications](docs/publications.md)
- [Acknowledgements](docs/acknowledgements.md)
- [Versions and releases](docs/versions.md)
- [Contributing](CONTRIBUTING.md)
- [ODK customizations](docs/odk-customizations.md)
- [GitHub workflows](.github/WORKFLOWS.md)

## History

An earlier MO version is available in the [Platform MaterialDigital application-ontologies repository](https://github.com/materialdigital/application-ontologies/tree/main/microscopy_ontology_MO). The current repository provides the basis for an ODK-managed, versioned MO development workflow.

## Citation

Bayerlein, B., Schilling, M., Curran, M., Campbell, C. E., Dima, A. A., Birkholz, H., and Lau, J. W. (2024). *Natural Language Processing-Driven Microscopy Ontology Development*. **Integrating Materials and Manufacturing Innovation**. [DOI: 10.1007/s40192-024-00378-y](https://doi.org/10.1007/s40192-024-00378-y).

For a particular ontology version, also cite the corresponding GitHub release once published.

## License

See the repository's existing `LICENSE` file. This overlay does not replace or change it.
