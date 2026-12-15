# ODK Repository Customizations

## Configuration

The authoritative ODK configuration is `src/ontology/mo-odk.yaml`. At the time of preparing this overlay (heading towards a first release) it specifies:

- `id: mo`, `repo: microscopy-ontology`, `github_org: materialdigital`
- `uribase: https://w3id.org/pmd/mo`
- `PMDco 3.0.0` via `mirror_from`
- `LOG 1.0.2` via `mirror_from`
- base/full/simple release artifacts in OWL and Turtle.

These parameters may changed after releases are fixed, respectively, e.g. by adjusting the version numbers of imported ontologies when importing the latest version of a specific point in time.

## After `odk update_repo`

ODK can regenerate the Makefile, GitHub Actions, SPARQL checks, ID policy and documentation templates. Before updating, current work is to be committed. After updating, `git diff` is to be inspected and intentionally customized files as needed to be restored.

The provided `apply-odk-overrides.sh` is an **opt-in** post-update helper. It checks the Makefile's PMDco and LOG mirror commands, native MO base-IRI, release-version pattern, and release copying behavior. It refuses unexpected patterns instead of guessing. Review the proposed diff before running release targets.
