import os


print(" test_file")
with open("test_file.txt", "w") as f:
    for like in f:
        print(line.strip())

prrint()


print("word count")
with open("test_file.txt2", "r") as f:
    for line in f:
        words = line.split()
        for word in words:
            print(word, 'words', line.strip())

print()


print("merging notes")
if os.path.exists("all-notes.txt"):
    print("File exists")
else:
    print("File does not exist")

content = ""
with open("test_file", "w") as f:
    content += "---sceince-notes.txt---\n"
    content += f.read() +"\n"
with open("test_file.txt2", "w") as f:
    content += "---test_file.txt2---\n"
    content += f.read() +"\n"

with open("all-notes.txt", "w") as out:
    out.write(content)
print("saved to all-notes.txt")
print()


if os.path.exists("all-notes.txt"):
    os.remove("all-notes.txt")
    print("all-notes.txt has been deleted")
else:
    print("all-notes.txt does not exist")