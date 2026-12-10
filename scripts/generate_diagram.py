#!/usr/bin/env python3
"""Regenerate the README Mermaid preview from module metadata."""
from pathlib import Path
import re
import sys

root = Path(__file__).resolve().parents[1]
modules = {}
for path in sorted((root / 'modules').glob('*.sh')):
    content = path.read_text()
    name = re.search(r'^# module: ([\w-]+)$', content, re.M)
    deps = re.search(r'^# depends: (.*)$', content, re.M)
    if not name or not deps or name.group(1) != path.stem:
        raise SystemExit(f'Invalid module metadata: {path}')
    modules[name.group(1)] = [d.strip() for d in deps.group(1).split(',') if d.strip()]
lines = ['flowchart LR', '    install["install.sh"]']
for name, deps in modules.items():
    lines.append(f'    {name}["{name}"]')
    if not deps:
        lines.append(f'    install --> {name}')
    for dep in deps:
        if dep not in modules:
            raise SystemExit(f'Unknown dependency {dep} in {name}')
        lines.append(f'    {dep} --> {name}')
block = '<!-- BEGIN GENERATED MODULE DIAGRAM -->\n```mermaid\n' + '\n'.join(lines) + '\n```\n<!-- END GENERATED MODULE DIAGRAM -->'
readme = root / 'README.md'
text = readme.read_text()
pattern = r'<!-- BEGIN GENERATED MODULE DIAGRAM -->.*?<!-- END GENERATED MODULE DIAGRAM -->'
if re.search(pattern, text, re.S):
    updated = re.sub(pattern, lambda _: block, text, flags=re.S)
else:
    updated = text.rstrip() + '\n\n## Module diagram\n\n' + block + '\n'
if '--check' in sys.argv:
    if updated != text:
        raise SystemExit('README diagram is stale; run python3 scripts/generate_diagram.py')
else:
    readme.write_text(updated)
