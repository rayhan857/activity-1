try:
    myFile = open("test_file.txt","r")
    content = myFile.readlines()
    for line in content:
        print(f"\n{line}")
    myFile.close()
finally:
    print("File found")

