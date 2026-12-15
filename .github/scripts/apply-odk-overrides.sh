#!/usr/bin/env bash
set -euo pipefail
cd "$(git rev-parse --show-toplevel)/src/ontology"
python3 - <<'PYCODE'
from pathlib import Path
import re
p=Path('Makefile');s=p.read_text();original=s
checks=[
 ('PMDco mirror',r'(convert\s+-I\s+)https://w3id.org/pmd/co(?:/[^\s]+)?(?=\s+-o\s+tmp/mirror-pmdco\.owl)',r'\g<1>https://w3id.org/pmd/co/3.0.0'),
 ('LOG mirror',r'(convert\s+-I\s+)https://w3id.org/pmd/log(?:/[^\s]+)?(?=\s+-o\s+tmp/mirror-log_ao\.owl)',r'\g<1>https://w3id.org/pmd/log/1.0.2'),
]
for name,pattern,repl in checks:
 s,n=re.subn(pattern,repl,s)
 if n!=1: raise SystemExit(f'Unexpected Makefile layout for {name}: {n} matches')
if 'remove --base-iri https://w3id.org/pmd/mo/MO_ --axioms external' not in s:
 s,n=re.subn(r'remove --base-iri https://[^\s]+ --axioms external',
              'remove --base-iri https://w3id.org/pmd/mo/MO_ --axioms external',s)
 if n!=1:raise SystemExit('Could not safely identify native base IRI rule')
# Release number is intentionally not hard-coded; configure it deliberately for each release.
old='\trsync -R $(RELEASE_ASSETS) $(RELEASEDIR)'
if old in s:s=s.replace(old,'\tcp $(RELEASE_ASSETS) $(RELEASEDIR)')
elif '\tcp $(RELEASE_ASSETS) $(RELEASEDIR)' not in s:raise SystemExit('Unknown release copy rule')
if s!=original:p.write_text(s)
print('MO Makefile overrides applied; review git diff before testing.')
PYCODE
