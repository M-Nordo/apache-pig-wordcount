import os

if not os.path.exists('data'):
    os.makedirs('data')

words = ["apple", "banana", "cherry", "apple", "date", "banana", "apple", "fig", "cherry"]

with open('data/data.txt', 'w') as f:
    for i in range(100):
        line = " ".join([words[i % len(words)] for i in range(5)])
        f.write(line + "\n")

print("data/data.txt oluşturuldu.")