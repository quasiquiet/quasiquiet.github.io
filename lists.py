# Stack the header of every post into one list, newest first. home.html lays it out.
from glob import glob

headers = []
for name in glob("[!_]*.md"):
    typed = open(name).read().split("---\n")[1]  # what's between the two --- lines
    header = f"page: {name[:-3]}.html\n{typed}"
    if "\ndate: " in header:  # a file with no date, like about.md, isn't a post
        headers.append(header)

headers.sort(key=lambda header: header.partition("\ndate: ")[2], reverse=True)

print("---\nposts:")
for header in headers:
    print("- " + header.strip().replace("\n", "\n  "))
print("---")
