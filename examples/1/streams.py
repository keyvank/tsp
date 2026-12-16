import random

count = 0
for _ in range(100000):
    a = random.random() < 0.3
    b = random.random() < 0.5
    if a and b:
        count += 1
print(count / 100000)
