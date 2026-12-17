#!/usr/bin/env python3
"""
Extract PE resources from UEStudio.exe and uesres.dll using pefile.
Saves resources to Resources/ReferenceOnly/UEStudio/
"""

import os
import sys
import hashlib
import json
from pathlib import Path

try:
    import pefile
except ImportError:
    print("pefile not installed. Install with: pip install pefile")
    sys.exit(1)

# Paths
UESTUDIO_EXE = r"C:\Program Files\IDM Computer Solutions\UEStudio\UEStudio.exe"
UERES_DLL = r"C:\Program Files\IDM Computer Solutions\UEStudio\uesres.dll"
OUTPUT_DIR = Path(r"C:\PRG\XDCODE\PRJ\UISTUDIO\Resources\ReferenceOnly\UEStudio")

# Resource type constants (from winnt.h)
RT_CURSOR = 1
RT_BITMAP = 2
RT_ICON = 3
RT_MENU = 4
RT_DIALOG = 5
RT_STRING = 6
RT_FONTDIR = 7
RT_FONT = 8
RT_ACCELERATOR = 9
RT_RCDATA = 10
RT_MESSAGETABLE = 11
RT_GROUP_CURSOR = 12
RT_GROUP_ICON = 14
RT_VERSION = 16
RT_MANIFEST = 24

RESOURCE_TYPE_NAMES = {
    RT_CURSOR: "CURSOR",
    RT_BITMAP: "BITMAP",
    RT_ICON: "ICON",
    RT_MENU: "MENU",
    RT_DIALOG: "DIALOG",
    RT_STRING: "STRING",
    RT_FONTDIR: "FONTDIR",
    RT_FONT: "FONT",
    RT_ACCELERATOR: "ACCELERATOR",
    RT_RCDATA: "RCDATA",
    RT_MESSAGETABLE: "MESSAGETABLE",
    RT_GROUP_CURSOR: "GROUP_CURSOR",
    RT_GROUP_ICON: "GROUP_ICON",
    RT_VERSION: "VERSION",
    RT_MANIFEST: "MANIFEST",
}

def get_type_name(type_id):
    return RESOURCE_TYPE_NAMES.get(type_id, f"TYPE_{type_id}")

def compute_sha256(data):
    return hashlib.sha256(data).hexdigest()

def extract_resource(pe, entry, output_dir, source_name):
    """Extract a single resource entry to file."""
    try:
        data = entry.data
        if data is None:
            return None
        
        # Get resource data
        offset = data.struct.OffsetToData
        size = data.struct.Size
        raw_data = pe.get_data(offset, size)
        
        if raw_data is None or len(raw_data) == 0:
            return None
        
        # Compute hash
        sha256 = compute_sha256(raw_data)
        
        # Determine output filename
        type_name = get_type_name(entry.type_id if hasattr(entry, 'type_id') else entry.id)
        name = entry.name if entry.name else str(entry.id)
        lang = entry.lang if hasattr(entry, 'lang') else 0
        
        # Sanitize filename
        safe_name = str(name).replace('/', '_').replace('\\', '_')
        safe_type = type_name.replace('/', '_')
        
        # Create type-specific subdirectory
        type_dir = output_dir / safe_type
        type_dir.mkdir(parents=True, exist_ok=True)
        
        # Determine extension based on type
        ext_map = {
            'ICON': '.ico',
            'GROUP_ICON': '.ico',
            'BITMAP': '.bmp',
            'CURSOR': '.cur',
            'GROUP_CURSOR': '.cur',
            'MANIFEST': '.manifest',
            'VERSION': '.version',
            'STRING': '.txt',
            'MENU': '.menu',
            'DIALOG': '.dlg',
            'ACCELERATOR': '.accel',
            'RCDATA': '.bin',
            'MESSAGETABLE': '.bin',
            'FONTDIR': '.bin',
            'FONT': '.bin',
        }
        ext = ext_map.get(safe_type, '.bin')
        
        # Filename
        filename = f"{source_name}_{safe_type}_{safe_name}_{lang:04x}_{sha256[:16]}{ext}"
        filepath = type_dir / filename
        
        # Write file
        with open(filepath, 'wb') as f:
            f.write(raw_data)
        
        # Return metadata
        name_raw = str(entry.name) if entry.name is not None else ""
        return {
            'source': source_name,
            'type': safe_type,
            'type_id': entry.type_id if hasattr(entry, 'type_id') else entry.id,
            'name': safe_name,
            'name_raw': name_raw,
            'id': entry.id,
            'language': lang,
            'offset': offset,
            'size': size,
            'sha256': sha256,
            'output_file': str(filepath.relative_to(OUTPUT_DIR)),
        }
    except Exception as e:
        print(f"  Error extracting resource: {e}")
        return None

def process_pe_file(pe_path, source_name):
    """Process a PE file and extract all resources."""
    print(f"\nProcessing {source_name}: {pe_path}")
    
    if not os.path.exists(pe_path):
        print(f"  File not found: {pe_path}")
        return []
    
    try:
        pe = pefile.PE(pe_path)
    except Exception as e:
        print(f"  Failed to parse PE: {e}")
        return []
    
    if not hasattr(pe, 'DIRECTORY_ENTRY_RESOURCE'):
        print(f"  No resource directory found")
        return []
    
    metadata = []
    resource_count = 0
    
    for resource_type in pe.DIRECTORY_ENTRY_RESOURCE.entries:
        type_id = resource_type.id if hasattr(resource_type, 'id') else resource_type.struct.Id
        type_name = get_type_name(type_id)
        
        print(f"  Type: {type_name} (ID: {type_id})")
        
        if hasattr(resource_type, 'directory'):
            for resource_id in resource_type.directory.entries:
                if hasattr(resource_id, 'directory'):
                    for resource_lang in resource_id.directory.entries:
                        if hasattr(resource_lang, 'data'):
                            meta = extract_resource(pe, resource_lang, OUTPUT_DIR / source_name, source_name)
                            if meta:
                                meta['type'] = type_name
                                meta['type_id'] = type_id
                                res_name = resource_id.id if hasattr(resource_id, 'id') else resource_id.struct.Id
                                meta['name'] = str(res_name) if res_name is not None else ""
                                res_name_raw = resource_id.name
                                meta['name_raw'] = str(res_name_raw) if res_name_raw is not None else ""
                                res_lang = resource_lang.id if hasattr(resource_lang, 'id') else resource_lang.struct.Id
                                meta['language'] = res_lang
                                metadata.append(meta)
                                resource_count += 1
    
    print(f"  Extracted {resource_count} resources")
    return metadata

def main():
    print("=" * 60)
    print("PE Resource Extraction for UIStudio")
    print("=" * 60)
    
    # Create output directory
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    
    all_metadata = []
    
    # Process UEStudio.exe
    all_metadata.extend(process_pe_file(UESTUDIO_EXE, "UEStudio"))
    
    # Process uesres.dll
    all_metadata.extend(process_pe_file(UERES_DLL, "uesres"))
    
    # Save metadata index
    index_file = OUTPUT_DIR / "extraction_index.json"
    with open(index_file, 'w', encoding='utf-8') as f:
        json.dump({
            'extraction_date': '2026-12-10',
            'tools': 'pefile',
            'sources': [
                {'name': 'UEStudio.exe', 'path': UESTUDIO_EXE},
                {'name': 'uesres.dll', 'path': UERES_DLL},
            ],
            'total_resources': len(all_metadata),
            'resources': all_metadata
        }, f, indent=2)
    
    print(f"\n{'=' * 60}")
    print(f"Extraction complete: {len(all_metadata)} resources extracted")
    print(f"Index saved to: {index_file}")
    print(f"Output directory: {OUTPUT_DIR}")

if __name__ == "__main__":
    main()