import os 
if os.path.exists( 'test_file.txt'):
    print("File exists")
    os.remove('test_file.txt')
else:
    print('file does not exist')