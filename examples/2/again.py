def concert(check, forget=False):
    last = None
    heard = []
    played = []
    for number, note in [(41, "C"), (42, "C")]:
        reply = None
        while reply != number:
            heard.append((number, note))
            key = note if check == "pitch" else number
            if check == "nothing" or key != last:
                played.append(note)
                last = key
            reply = number
            if len(heard) == 1:  # lose the first reply
                reply = None
                if forget:
                    last = None
    return heard, "".join(played)

for check in ["nothing", "pitch", "number"]:
    print(concert(check))
print(concert("number", forget=True))
