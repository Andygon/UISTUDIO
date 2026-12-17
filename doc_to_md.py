#!/usr/bin/env python3
"""
Convert DOC/DOCX files to Markdown using python-docx.
Usage: python doc_to_md.py <source_file> <dest_file>
"""

import sys
import os
import re
from pathlib import Path

try:
    from docx import Document
except ImportError:
    print("python-docx not installed. Run: pip install python-docx")
    sys.exit(1)


def doc_to_md(doc_path, md_path):
    try:
        doc = Document(doc_path)
    except Exception as e:
        print(f"Error opening {doc_path}: {e}")
        return False
        
    md_lines = []
    
    for para in doc.paragraphs:
        text = para.text.strip()
        if not text:
            md_lines.append('')
            continue
            
        # Check style for headings
        style_name = para.style.name.lower() if para.style else ''
        
        if 'heading 1' in style_name or 'title' in style_name:
            md_lines.append(f'\n# {text}\n')
        elif 'heading 2' in style_name:
            md_lines.append(f'\n## {text}\n')
        elif 'heading 3' in style_name:
            md_lines.append(f'\n### {text}\n')
        elif 'heading 4' in style_name:
            md_lines.append(f'\n#### {text}\n')
        elif 'heading 5' in style_name:
            md_lines.append(f'\n##### {text}\n')
        elif 'heading 6' in style_name:
            md_lines.append(f'\n###### {text}\n')
        else:
            # Check for bold/italic in runs
            formatted_text = ''
            for run in para.runs:
                run_text = run.text
                if not run_text:
                    continue
                if run.bold and run.italic:
                    run_text = f'***{run_text}***'
                elif run.bold:
                    run_text = f'**{run_text}**'
                elif run.italic:
                    run_text = f'*{run_text}*'
                if run.underline:
                    run_text = f'_{run_text}_'
                formatted_text += run_text
            
            if formatted_text:
                md_lines.append(formatted_text)
            else:
                md_lines.append(text)
    
    # Process tables
    for table in doc.tables:
        md_lines.append('\n')
        # Header row
        if table.rows:
            header_cells = [cell.text.strip() for cell in table.rows[0].cells]
            md_lines.append('| ' + ' | '.join(header_cells) + ' |')
            md_lines.append('| ' + ' | '.join(['---'] * len(header_cells)) + ' |')
            # Data rows
            for row in table.rows[1:]:
                row_cells = [cell.text.strip() for cell in row.cells]
                # Pad to match header
                while len(row_cells) < len(header_cells):
                    row_cells.append('')
                md_lines.append('| ' + ' | '.join(row_cells[:len(header_cells)]) + ' |')
        md_lines.append('\n')
    
    # Join and clean up
    md = '\n'.join(md_lines)
    md = re.sub(r'\n{3,}', '\n\n', md)
    md = md.strip()
    
    try:
        with open(md_path, 'w', encoding='utf-8') as f:
            f.write(md)
        return True
    except Exception as e:
        print(f"Error writing {md_path}: {e}")
        return False


def main():
    if len(sys.argv) < 3:
        print("Usage: python doc_to_md.py <source_file> <dest_file>")
        sys.exit(1)
        
    src = Path(sys.argv[1])
    dest = Path(sys.argv[2])
    
    if not src.exists():
        print(f"Source file {src} does not exist")
        sys.exit(1)
        
    dest.parent.mkdir(parents=True, exist_ok=True)
    
    if doc_to_md(src, dest):
        print(f"OK: {src.name} -> {dest.name}")
    else:
        print(f"FAIL: {src.name}")
        sys.exit(1)


if __name__ == '__main__':
    main()