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

# Also show ICON details
print('\n--- ICON, GROUP_ICON, BITMAP, MENU, DIALOG, STRING resources ---')
for r in data['resources']:
    if r['type'] in ('ICON', 'GROUP_ICON', 'BITMAP', 'MENU', 'DIALOG', 'STRING'):
        print(f"  {r['source']} / {r['type']} / name={r['name']} / lang={r['language']} / size={r['size']} / file={r['output_file']}")