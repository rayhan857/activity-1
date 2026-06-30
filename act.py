try:
    myFile = open("test_file.txt","r")
    content = myFile.readlines()
    for line in content:
        print(f"\n{line}")
    myFile.close()
except FileNotFoundError:
    print("File not found. Please check the file path and try again.")