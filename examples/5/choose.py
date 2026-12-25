import secrets, hashlib

def commitment(name, choice, salt):
    data = name + ":" + choice + ":" + salt
    return hashlib.sha256(data.encode("ascii")).hexdigest()

name = input("Name? (Alice/Bob) ")
choice = input("Choice? (R/P/S)")
if name not in ("Alice", "Bob") or choice not in ("R", "P", "S"):
    raise ValueError("Invalid name or choice")

salt = secrets.token_hex(16)

commit = commitment(name, choice, salt)

print("Salt (Reveal it later!):", salt)
print("Commit:", commit)

# Reveal choice and salt later
