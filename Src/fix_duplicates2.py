content = open('EditorControl.prg', 'r', encoding='latin-1').read()

# Find the second occurrence of "// Keywords" and remove everything from there until ENDCLASS
# but keep only the first ENDCLASS

# Find the first occurrence of "// Keywords" 
first_keywords = content.find("// Keywords")
second_keywords = content.find("// Keywords", first_keywords + 1)

# Find ENDCLASS after the second keywords
endclass_pos = content.find("ENDCLASS", second_keywords)

# Remove everything from second "// Keywords" to ENDCLASS (inclusive)
# and replace with just ENDCLASS
if second_keywords != -1 and endclass_pos != -1:
    # Keep everything before second "// Keywords" and add ENDCLASS
    new_content = content[:second_keywords].rstrip() + "\nENDCLASS\n" + content[endclass_pos + len("ENDCLASS"):]
    open('EditorControl.prg', 'w', encoding='latin-1').write(new_content)
    print("Fixed!")
else:
    print("Could not find the duplicate section")

print("Done!")