#!/usr/bin/env python3
"""
Convert HTML files to Markdown.
Usage: python html_to_md.py <source_dir> <dest_dir>
"""

import os
import sys
import re
from html.parser import HTMLParser
from pathlib import Path

class HTMLToMarkdown(HTMLParser):
    def __init__(self):
        super().__init__()
        self.result = []
        self.in_code = False
        self.in_pre = False
        self.in_li = False
        self.in_p = False
        self.in_heading = False
        self.heading_level = 0
        self.skip_data = False
        self.list_stack = []
        self.in_table = False
        self.in_tr = False
        self.in_td = False
        self.table_rows = []
        self.current_row = []
        self.current_cell = []
        
    def handle_starttag(self, tag, attrs):
        tag = tag.lower()
        attrs_dict = dict(attrs)
        
        if tag in ('script', 'style', 'meta', 'link', 'head'):
            self.skip_data = True
            return
            
        if tag == 'h1':
            self.result.append('\n# ')
            self.in_heading = True
            self.heading_level = 1
        elif tag == 'h2':
            self.result.append('\n## ')
            self.in_heading = True
            self.heading_level = 2
        elif tag == 'h3':
            self.result.append('\n### ')
            self.in_heading = True
            self.heading_level = 3
        elif tag == 'h4':
            self.result.append('\n#### ')
            self.in_heading = True
            self.heading_level = 4
        elif tag == 'h5':
            self.result.append('\n##### ')
            self.in_heading = True
            self.heading_level = 5
        elif tag == 'h6':
            self.result.append('\n###### ')
            self.in_heading = True
            self.heading_level = 6
        elif tag == 'p':
            if not self.in_p:
                self.result.append('\n\n')
            self.in_p = True
        elif tag == 'br':
            self.result.append('\n')
        elif tag == 'hr':
            self.result.append('\n---\n')
        elif tag == 'b' or tag == 'strong':
            self.result.append('**')
        elif tag == 'i' or tag == 'em':
            self.result.append('*')
        elif tag == 'u':
            self.result.append('_')
        elif tag == 'code':
            if not self.in_pre:
                self.result.append('`')
            self.in_code = True
        elif tag == 'pre':
            self.result.append('\n```\n')
            self.in_pre = True
        elif tag == 'a':
            href = attrs_dict.get('href', '')
            if href:
                self.result.append(f'[')
                self.href_buffer = href
        elif tag == 'ul':
            self.list_stack.append('ul')
        elif tag == 'ol':
            self.list_stack.append('ol')
        elif tag == 'li':
            self.in_li = True
            indent = '  ' * (len(self.list_stack) - 1)
            if self.list_stack and self.list_stack[-1] == 'ol':
                self.result.append(f'\n{indent}1. ')
            else:
                self.result.append(f'\n{indent}- ')
        elif tag == 'table':
            self.in_table = True
            self.table_rows = []
        elif tag == 'tr':
            self.in_tr = True
            self.current_row = []
        elif tag == 'td' or tag == 'th':
            self.in_td = True
            self.current_cell = []
        elif tag == 'img':
            src = attrs_dict.get('src', '')
            alt = attrs_dict.get('alt', '')
            if src:
                self.result.append(f'![{alt}]({src})')
        elif tag == 'blockquote':
            self.result.append('\n> ')
        elif tag == 'div':
            pass  # ignore divs
        elif tag == 'span':
            pass  # ignore spans
        elif tag == 'body':
            pass
        elif tag == 'html':
            pass
        elif tag == 'title':
            pass
            
    def handle_endtag(self, tag):
        tag = tag.lower()
        
        if tag in ('script', 'style', 'meta', 'link', 'head'):
            self.skip_data = False
            return
            
        if tag in ('h1', 'h2', 'h3', 'h4', 'h5', 'h6'):
            self.result.append('\n')
            self.in_heading = False
            self.heading_level = 0
        elif tag == 'p':
            self.in_p = False
        elif tag == 'b' or tag == 'strong':
            self.result.append('**')
        elif tag == 'i' or tag == 'em':
            self.result.append('*')
        elif tag == 'u':
            self.result.append('_')
        elif tag == 'code':
            if not self.in_pre:
                self.result.append('`')
            self.in_code = False
        elif tag == 'pre':
            self.result.append('\n```\n')
            self.in_pre = False
        elif tag == 'a':
            if hasattr(self, 'href_buffer'):
                self.result.append(f']({self.href_buffer})')
                delattr(self, 'href_buffer')
        elif tag == 'ul' or tag == 'ol':
            if self.list_stack:
                self.list_stack.pop()
        elif tag == 'li':
            self.in_li = False
        elif tag == 'table':
            self.in_table = False
            # Output table
            if self.table_rows:
                self.result.append('\n')
                # Header row
                if self.table_rows:
                    header = self.table_rows[0]
                    self.result.append('| ' + ' | '.join(header) + ' |\n')
                    self.result.append('| ' + ' | '.join(['---'] * len(header)) + ' |\n')
                    for row in self.table_rows[1:]:
                        # Pad row to match header length
                        while len(row) < len(header):
                            row.append('')
                        self.result.append('| ' + ' | '.join(row[:len(header)]) + ' |\n')
                self.result.append('\n')
            self.table_rows = []
        elif tag == 'tr':
            self.in_tr = False
            if self.current_row:
                self.table_rows.append(self.current_row)
        elif tag == 'td' or tag == 'th':
            self.in_td = False
            cell_text = ''.join(self.current_cell).strip()
            self.current_row.append(cell_text)
        elif tag == 'blockquote':
            self.result.append('\n')
            
    def handle_data(self, data):
        if self.skip_data:
            return
        if self.in_heading or self.in_p or self.in_code or self.in_pre or self.in_li or self.in_td:
            # Clean up whitespace
            data = re.sub(r'\s+', ' ', data)
            data = data.strip()
            if data:
                if self.in_td:
                    self.current_cell.append(data)
                else:
                    self.result.append(data)
                    
    def handle_entityref(self, name):
        if not self.skip_data:
            self.result.append(f'&{name};')
            
    def handle_charref(self, name):
        if not self.skip_data:
            self.result.append(f'&#{name};')
            
    def get_markdown(self):
        return ''.join(self.result).strip()


def convert_html_to_md(html_file, md_file):
    try:
        with open(html_file, 'r', encoding='utf-8', errors='ignore') as f:
            html = f.read()
    except Exception as e:
        print(f"Error reading {html_file}: {e}")
        return False
        
    parser = HTMLToMarkdown()
    try:
        parser.feed(html)
    except Exception as e:
        print(f"Error parsing {html_file}: {e}")
        return False
        
    md = parser.get_markdown()
    
    # Post-process: clean up multiple blank lines
    md = re.sub(r'\n{3,}', '\n\n', md)
    
    try:
        with open(md_file, 'w', encoding='utf-8') as f:
            f.write(md)
        return True
    except Exception as e:
        print(f"Error writing {md_file}: {e}")
        return False


def main():
    if len(sys.argv) < 3:
        print("Usage: python html_to_md.py <source_dir> <dest_dir>")
        sys.exit(1)
        
    src_dir = Path(sys.argv[1])
    dest_dir = Path(sys.argv[2])
    
    if not src_dir.exists():
        print(f"Source directory {src_dir} does not exist")
        sys.exit(1)
        
    dest_dir.mkdir(parents=True, exist_ok=True)
    
    html_files = list(src_dir.rglob('*.htm')) + list(src_dir.rglob('*.html'))
    print(f"Found {len(html_files)} HTML files to convert")
    
    success = 0
    failed = 0
    
    for html_file in html_files:
        # Skip css, js, img, lib directories
        if any(part in ('css', 'js', 'img', 'lib') for part in html_file.parts):
            continue
            
        rel_path = html_file.relative_to(src_dir)
        md_file = dest_dir / rel_path.with_suffix('.md')
        md_file.parent.mkdir(parents=True, exist_ok=True)
        
        if convert_html_to_md(html_file, md_file):
            success += 1
            print(f"  OK: {rel_path}")
        else:
            failed += 1
            print(f"  FAIL: {rel_path}")
            
    print(f"\nDone: {success} converted, {failed} failed")


if __name__ == '__main__':
    main()