# GitHub Actions Workflows

This repository uses ODK-oriented checks and a separate versioned documentation deployment. The intended development sequence is:

1. **Edit** the ontology, term lists, configuration or documentation.
2. **Validate** with local ODK `make test` and automated CI checks.
3. **Review and merge** a pull request into `main`.
4. **Prepare release artifacts** using the ODK release procedure.
5. **Commit and push** the release files.
6. **Create a GitHub release tag** (`vX.Y.Z`) pointing at the commit containing the artifacts.
7. **Deploy HTML documentation** for that tag and all previously tagged stable versions.

The `quality-checks.yml` workflow performs additional ROBOT checks on MO-owned entities. The `deploy_docs.yml` workflow runs on release tags or manual dispatch. The two workflows are independent unless explicitly linked by GitHub Actions or branch protection.

The included `qc.yml` is a CI workflow using a pinned ODK container and the `odk-core[workflows]` Python package for Makefile compatibility. It may need adjustment to match the ODK version that generated the actual Makefile.

**Important:** GitHub Pages and w3id.org are separate: Pages hosts the documentation and ontology files; w3id redirects must be configured and reviewed separately.
