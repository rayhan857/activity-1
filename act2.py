

file = open("test_file.txt", "r")
content = file.readlines()
print("Data type of content:", type(content).__name__)

count_of_lines = len(content)
print("Total number of lines in our file : ", count_of_lines)

file.close()