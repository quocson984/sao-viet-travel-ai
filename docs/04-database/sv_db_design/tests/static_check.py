"""Structural catalog validation only. Does not parse SQL or invoke Prisma/PostgreSQL."""
from pathlib import Path
import json
import sys

def main() -> int:
    root = Path(__file__).resolve().parents[1]
    catalog = json.loads((root / 'docs/model_catalog.json').read_text(encoding='utf-8'))
    tables = {m['table']: m for m in catalog['models']}
    errors = []
    for name, model in tables.items():
        fields = {f['name']: f for f in model['fields']}
        if len(fields) != len(model['fields']):
            errors.append(f'{name}: duplicate column')
        for key in [model['pk']] + model['uniques'] + model['indexes']:
            if not set(key).issubset(fields):
                errors.append(f'{name}: unknown column in key {key}')
        for fk in model['fks']:
            parent = tables.get(fk['ref'])
            if parent is None:
                errors.append(f'{name}: missing referenced table {fk["ref"]}')
                continue
            if fk['refs'] not in [parent['pk']] + parent['uniques']:
                errors.append(f'{name}: FK target not unique {fk["name"]}')
            pf = {f['name']: f for f in parent['fields']}
            for a, b in zip(fk['cols'], fk['refs']):
                if a not in fields or b not in pf or fields[a]['type'] != pf[b]['type']:
                    errors.append(f'{name}: invalid or mismatched FK {a} -> {b}')
    result = {
        'tables': len(tables),
        'columns': sum(len(m['fields']) for m in tables.values()),
        'foreign_keys': sum(len(m['fks']) for m in tables.values()),
        'enums': len(catalog['enums']),
        'static_errors': errors,
        'runtime_validation': 'NOT RUN: structural checks do not validate executable SQL or Prisma.'
    }
    print(json.dumps(result, indent=2))
    return 1 if errors else 0

if __name__ == '__main__':
    sys.exit(main())
