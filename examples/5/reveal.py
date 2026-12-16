import secrets, hashlib

def commitment(name, choice, salt):
    data = name + ":" + choice + ":" + salt
    return hashlib.sha256(data.encode("ascii")).hexdigest()

alice_commit = input("Alice commitment? ")
bob_commit = input("Bob commitment? ")

def reveal(name, saved):
    choice = input(name + " choice? ")
    salt = input(name + " salt? ")
    if choice not in ("R", "P", "S"):
        raise ValueError(name + " has made an invalid move!")
    if commitment(name, choice, salt) != saved:
        raise ValueError(name + "'s envelope doesn't match!")
    return choice


alice_choice = reveal("Alice", alice_commit)
bob_choice = reveal("Bob", bob_commit)

if alice_choice == bob_choice:
    print("Draw!")
elif alice_choice + bob_choice in ("RS", "SP", "PR"):
    print("Alice wins!")
else:
    print("Bob wins!")
