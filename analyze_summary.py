import json
from collections import Counter

with open(r'C:\PRG\XDCODE\PRJ\UISTUDIO\Resources\ReferenceOnly\UEStudio\extraction_index.json', 'r') as f:
    data = json.load(f)

# Count by type and source
type_counts = Counter()
for r in data['resources']:
    type_counts[(r['source'], r['type'])] += 1

print("Resource counts by source and type:")
for (source, rtype), count in sorted(type_counts.items()):
    print(f'{source} / {rtype}: {count}')

print(f"\nTotal resources: {sum(type_counts.values())}")

# Language distribution
lang_counts = Counter()
for r in data['resources']:
    lang_counts[r['language']] += 1
print("\nLanguage distribution:")
for lang, count in sorted(lang_counts.items()):
    print(f'  0x{lang:04x} ({lang}): {count}')