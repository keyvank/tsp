from secrets import randbelow
from itertools import combinations

P = 19

def share(s):
    if not 0 <= s < P:
        raise ValueError("No such locker")
    a, b = randbelow(P), randbelow(P)
    return [(x, (s + a*x + b*x*x) % P) for x in range(1, 6)]

def recover(trio):
    if len(trio) != 3 or len({x for x, y in trio}) != 3:
        raise ValueError("I need three different friends")
    result = 0
    for x, y in trio:
        if x not in range(1, 6) or y not in range(P):
            raise ValueError("Bad share")
        weight = 1
        for u, v in trio:
            if u != x:
                weight = weight * (-u) * pow(x - u, -1, P) % P
        result += weight * y
    return result % P

print(recover([(1, 14), (3, 1), (5, 9)]))
friends = share(7)
answers = [recover(group) for group in combinations(friends, 3)]
print(answers)
assert answers == [7] * 10
